package com.ruoyi.common.utils;

import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;

@Slf4j
@Component
public class FfmpegUtil {

    /**
     * 执行FFmpeg命令
     */
    public boolean executeCommand(String command) {
        try {
            log.info("执行FFmpeg命令: {}", command);
            Process process = Runtime.getRuntime().exec(command);

            // 读取错误流（FFmpeg的输出信息通常在错误流中）
            new Thread(() -> {
                try (BufferedReader errorReader = new BufferedReader(
                        new InputStreamReader(process.getErrorStream()))) {
                    String line;
                    while ((line = errorReader.readLine()) != null) {
                        log.info("FFmpeg输出: {}", line);
                    }
                } catch (IOException e) {
                    log.error("读取FFmpeg错误流失败", e);
                }
            }).start();

            // 等待命令执行完成
            int exitCode = process.waitFor();
            if (exitCode == 0) {
                log.info("FFmpeg命令执行成功");
                return true;
            } else {
                log.error("FFmpeg命令执行失败，退出码: {}", exitCode);
                return false;
            }
        } catch (Exception e) {
            log.error("执行FFmpeg命令异常", e);
            return false;
        }
    }

    /**
     * 开始直播推流
     */
    public boolean startLiveStream(String inputPath, String outputUrl, String resolution) {
        // FFmpeg命令参数
        String command = String.format(
                "ffmpeg -re -i %s -vcodec libx264 -acodec aac -preset ultrafast -tune zerolatency " +
                        "-f flv -s %s -r 25 -b:v 800k -b:a 64k -maxrate 800k -bufsize 1600k -threads 2 %s",
                inputPath, resolution, outputUrl
        );

        return executeCommand(command);
    }

    /**
     * 停止直播推流
     */
    public boolean stopLiveStream(String outputUrl) {
        // 查找并杀死对应的FFmpeg进程
        String command = String.format(
                "pkill -f \"ffmpeg.*%s\"",
                outputUrl.replace("/", "\\/")
        );

        return executeCommand(command);
    }
}