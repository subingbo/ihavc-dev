package com.ruoyi.common.utils;

import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.TimeUnit;

@Slf4j
@Component
public class FfmpegUtil {

    private static final String CONTAINER_PREFIX = "ihavc-publisher-";
    private static final String DEMO_PUBLISHER = "ihavc-srs-publisher";

    private final ConcurrentHashMap<String, String> publishers = new ConcurrentHashMap<>();

    @Value("${live.ffmpeg.image:mwader/static-ffmpeg:7.1.1}")
    private String ffmpegImage;

    @Value("${live.ffmpeg.srs-container:ihavc-srs}")
    private String srsContainer;

    /**
     * 执行FFmpeg命令（字符串版本）
     */
    public boolean executeCommand(String command) {
        String[] args = command.split("\\s+");
        return executeCommand(args);
    }

    /**
     * 兼容旧实现：在 nginx_live 容器里 docker exec ffmpeg。
     */
    public boolean executeCommand(String[] ffmpegArgs) {
        try {
            List<String> command = new ArrayList<>();
            command.add("docker");
            command.add("exec");
            command.add("nginx_live");
            command.add("ffmpeg");
            command.addAll(Arrays.asList(ffmpegArgs));

            log.info("执行Docker命令: {}", String.join(" ", command));

            Process process = new ProcessBuilder(command)
                    .redirectErrorStream(true)
                    .start();

            new Thread(() -> {
                try (BufferedReader errorReader = new BufferedReader(
                        new InputStreamReader(process.getErrorStream()))) {
                    String line;
                    while ((line = errorReader.readLine()) != null) {
                        log.info("输出: {}", line);
                    }
                } catch (IOException e) {
                    log.error("读取输出流失败", e);
                }
            }).start();

            int exitCode = process.waitFor();
            return exitCode == 0;

        } catch (Exception e) {
            log.error("执行Docker命令异常", e);
            return false;
        }
    }

    public boolean startLiveStream(String inputPath, String outputUrl, String resolution) {
        String[] ffmpegArgs = {
                "-re",
                "-i", inputPath,
                "-vcodec", "libx264",
                "-acodec", "aac",
                "-f", "flv",
                "-s", resolution,
                outputUrl
        };
        return executeCommand(ffmpegArgs);
    }

    public boolean stopLiveStream(String streamKey) {
        try {
            String[] dockerCommand = {
                    "docker", "exec", "nginx_live",
                    "pkill", "-f", String.format("ffmpeg.*%s", streamKey)
            };
            log.info("停止直播流: {}", String.join(" ", dockerCommand));
            Process process = new ProcessBuilder(dockerCommand).start();
            int exitCode = process.waitFor();
            if (exitCode == 0) {
                log.info("成功停止直播流: {}", streamKey);
                return true;
            }
            log.warn("未找到对应的FFmpeg进程: {}", streamKey);
            return false;
        } catch (Exception e) {
            log.error("停止直播流异常", e);
            return false;
        }
    }

    /**
     * 用独立 Docker ffmpeg 容器向 SRS 推 testsrc，立即返回（docker run -d）。
     */
    public void startDockerTestsrc(String streamKey) {
        String safeKey = sanitizeStreamKey(streamKey);
        String containerName = CONTAINER_PREFIX + safeKey;

        if (isDockerPublishing(safeKey)) {
            throw new IllegalStateException("该直播间已在推流");
        }

        String network = detectSrsNetwork();
        if (network == null || network.isEmpty()) {
            throw new IllegalStateException("未检测到 SRS 容器 " + srsContainer + "，请先启动 docker-compose.srs.yml");
        }

        stopDemoPublisherIfNeeded(safeKey);
        runDocker(Arrays.asList("docker", "rm", "-f", containerName), 15);

        List<String> cmd = new ArrayList<>();
        cmd.add("docker");
        cmd.add("run");
        cmd.add("-d");
        cmd.add("--name");
        cmd.add(containerName);
        cmd.add("--network");
        cmd.add(network);
        cmd.add("--restart");
        cmd.add("unless-stopped");
        cmd.add(ffmpegImage);
        cmd.addAll(Arrays.asList(
                "-hide_banner",
                "-loglevel", "warning",
                "-re",
                "-f", "lavfi",
                "-i", "testsrc=size=1280x720:rate=30",
                "-f", "lavfi",
                "-i", "sine=frequency=440:sample_rate=44100",
                "-c:v", "libx264",
                "-preset", "veryfast",
                "-tune", "zerolatency",
                "-pix_fmt", "yuv420p",
                "-g", "60",
                "-c:a", "aac",
                "-f", "flv",
                "rtmp://" + srsContainer + ":1935/live/" + safeKey
        ));

        CommandResult result = runDocker(cmd, 30);
        if (result.exitCode != 0 || result.stdout.trim().isEmpty()) {
            log.error("启动 ffmpeg 容器失败: exit={} out={} err={}", result.exitCode, result.stdout, result.stderr);
            throw new IllegalStateException(summarizeDockerError(result));
        }

        publishers.put(safeKey, containerName);
        log.info("已启动推流容器 {} -> {}", containerName, safeKey);
    }

    public boolean stopDockerTestsrc(String streamKey) {
        String safeKey = sanitizeStreamKey(streamKey);
        String containerName = publishers.getOrDefault(safeKey, CONTAINER_PREFIX + safeKey);
        CommandResult stop = runDocker(Arrays.asList("docker", "stop", "-t", "2", containerName), 20);
        runDocker(Arrays.asList("docker", "rm", "-f", containerName), 15);
        publishers.remove(safeKey);
        return stop.exitCode == 0 || (stop.stderr != null && stop.stderr.contains("No such container"));
    }

    public boolean isDockerPublishing(String streamKey) {
        String safeKey = sanitizeStreamKey(streamKey);
        String containerName = publishers.getOrDefault(safeKey, CONTAINER_PREFIX + safeKey);
        CommandResult result = runDocker(Arrays.asList("docker", "inspect", "-f", "{{.State.Running}}", containerName), 10);
        boolean running = result.exitCode == 0 && "true".equalsIgnoreCase(result.stdout.trim());
        if (running) {
            publishers.put(safeKey, containerName);
        }
        return running;
    }

    private void stopDemoPublisherIfNeeded(String streamKey) {
        if (!"fudan2026".equals(streamKey)) {
            return;
        }
        runDocker(Arrays.asList("docker", "update", "--restart=no", DEMO_PUBLISHER), 10);
        runDocker(Arrays.asList("docker", "stop", DEMO_PUBLISHER), 15);
    }

    private String detectSrsNetwork() {
        CommandResult result = runDocker(Arrays.asList(
                "docker", "inspect", "-f",
                "{{range $k, $v := .NetworkSettings.Networks}}{{$k}}{{end}}",
                srsContainer
        ), 10);
        if (result.exitCode != 0) {
            log.warn("无法检查 SRS 容器: {}", result.stderr);
            return null;
        }
        return result.stdout.trim();
    }

    private String sanitizeStreamKey(String streamKey) {
        if (streamKey == null || streamKey.isEmpty()) {
            throw new IllegalArgumentException("streamKey 不能为空");
        }
        if (!streamKey.matches("[A-Za-z0-9._-]{1,64}")) {
            throw new IllegalArgumentException("非法的 streamKey");
        }
        return streamKey;
    }

    private String summarizeDockerError(CommandResult result) {
        String err = result.stderr == null ? "" : result.stderr;
        if (err.contains("Cannot run program") || err.toLowerCase().contains("not recognized")) {
            return "本机未找到 docker 命令，无法启动 ffmpeg";
        }
        if (err.contains("Cannot connect") || err.contains("pipe") || err.contains("named pipe")) {
            return "本机 Docker 未启动，无法启动 ffmpeg";
        }
        if (err.toLowerCase().contains("not found") && err.toLowerCase().contains("image")) {
            return "找不到 ffmpeg 镜像 " + ffmpegImage;
        }
        if (!err.isEmpty()) {
            return "启动 ffmpeg 失败: " + err.split("\\r?\\n")[0];
        }
        return "启动 ffmpeg 失败，请确认 Docker 与 SRS 已运行";
    }

    private CommandResult runDocker(List<String> command, long timeoutSec) {
        CommandResult result = new CommandResult();
        try {
            ProcessBuilder pb = new ProcessBuilder(command);
            pb.redirectErrorStream(false);
            Process process = pb.start();
            String stdout = readFully(process.getInputStream());
            String stderr = readFully(process.getErrorStream());
            boolean finished = process.waitFor(timeoutSec, TimeUnit.SECONDS);
            if (!finished) {
                process.destroyForcibly();
                result.exitCode = -1;
                result.stderr = "命令超时: " + command.get(0);
                return result;
            }
            result.exitCode = process.exitValue();
            result.stdout = stdout;
            result.stderr = stderr;
            return result;
        } catch (Exception e) {
            log.error("执行命令失败: {}", command, e);
            result.exitCode = -1;
            result.stderr = e.getMessage();
            return result;
        }
    }

    private String readFully(java.io.InputStream input) throws IOException {
        StringBuilder sb = new StringBuilder();
        try (BufferedReader reader = new BufferedReader(new InputStreamReader(input, StandardCharsets.UTF_8))) {
            String line;
            while ((line = reader.readLine()) != null) {
                if (sb.length() > 0) {
                    sb.append('\n');
                }
                sb.append(line);
            }
        }
        return sb.toString();
    }

    private static class CommandResult {
        int exitCode;
        String stdout = "";
        String stderr = "";
    }
}
