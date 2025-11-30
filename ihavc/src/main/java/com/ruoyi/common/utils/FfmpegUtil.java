package com.ruoyi.common.utils;

import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

@Slf4j
@Component
public class FfmpegUtil {


    /**
     * 执行FFmpeg命令（字符串版本）
     */
    public boolean executeCommand(String command) {
        String[] args = command.split("\\s+");
        return executeCommand(args);
    }

    /**
     * 执行FFmpeg命令（现在是用了wsl的docker）
     */
    public boolean executeCommand(String[] ffmpegArgs) {
        try {
            // 构建Docker exec命令
            List<String> command = new ArrayList<>();
            command.add("docker");
            command.add("exec");
            command.add("nginx_live");  // 你的容器名
            command.add("ffmpeg");      // 容器内的ffmpeg命令
            command.addAll(Arrays.asList(ffmpegArgs));

            log.info("执行Docker命令: {}", String.join(" ", command));

//            //log.info("执行FFmpeg命令: {}", command);
//            Process process = Runtime.getRuntime().exec(wslCommand);

            Process process = new ProcessBuilder(command)
                    .redirectErrorStream(true)
                    .start();

            // 读取错误流（FFmpeg的输出信息通常在错误流中）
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

//            // 等待命令执行完成
//            int exitCode = process.waitFor();
//            if (exitCode == 0) {
//                log.info("FFmpeg命令执行成功");
//                return true;
//            } else {
//                log.error("FFmpeg命令执行失败，退出码: {}", exitCode);
//                return false;
//            }
//        } catch (Exception e) {
//            log.error("执行FFmpeg命令异常", e);
//            return false;
//        }

            int exitCode = process.waitFor();
            return exitCode == 0;

        } catch (Exception e) {
            log.error("执行Docker命令异常", e);
            return false;
        }

    }

//    /**
//     * 开始直播推流(直接操控系统内ffmpeg)
//     */
//    public boolean startLiveStream(String inputPath, String outputUrl, String resolution) {
//        // FFmpeg命令参数
//        String command = String.format(
//                "ffmpeg -re -i %s -vcodec libx264 -acodec aac -preset ultrafast -tune zerolatency " +
//                        "-f flv -s %s -r 25 -b:v 800k -b:a 64k -maxrate 800k -bufsize 1600k -threads 2 %s",
//                inputPath, resolution, outputUrl
//        );
//
//        return executeCommand(command);
//    }

    /**
     * 开始直播推流（在Docker容器中执行）
     */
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

//    /**
//     * 停止直播推流
//     */
//    public boolean stopLiveStream(String outputUrl) {
//        // 查找并杀死对应的FFmpeg进程
//        String command = String.format(
//                "pkill -f \"ffmpeg.*%s\"",
//                outputUrl.replace("/", "\\/")
//        );
//
//        return executeCommand(command);
//    }

    /**
     * 停止直播推流
     */
    public boolean stopLiveStream(String streamKey) {
        try {
            // 在Docker容器内查找并杀死对应的FFmpeg进程
            String[] dockerCommand = {
                    "docker", "exec", "nginx_live",
                    "pkill", "-f", String.format("ffmpeg.*%s", streamKey)
            };

            log.info("停止直播流: {}", String.join(" ", dockerCommand));

            Process process = new ProcessBuilder(dockerCommand).start();
            int exitCode = process.waitFor();

            // pkill返回0表示成功杀死进程，1表示未找到进程
            if (exitCode == 0) {
                log.info("成功停止直播流: {}", streamKey);
                return true;
            } else {
                log.warn("未找到对应的FFmpeg进程: {}", streamKey);
                return false;  // 或返回true，表示流已停止
            }

        } catch (Exception e) {
            log.error("停止直播流异常", e);
            return false;
        }
    }

}