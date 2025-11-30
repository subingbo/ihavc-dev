package com.ruoyi.system.service.impl;

import com.ruoyi.common.utils.FfmpegUtil;
import com.ruoyi.system.service.FfmpegService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

import java.io.BufferedReader;
import java.io.InputStreamReader;

@Slf4j
@Service
public class FfmpegServiceImpl implements FfmpegService {

    private final FfmpegUtil ffmpegUtil;

    public FfmpegServiceImpl(FfmpegUtil ffmpegUtil) {
        this.ffmpegUtil = ffmpegUtil;
    }

    @Override
    public boolean executeCommand(String command) {
        return ffmpegUtil.executeCommand(command);
    }

    @Override
    public boolean startLiveStream(String inputPath, String outputUrl, String resolution) {
        log.info("开始直播推流 - 输入源: {}, 输出地址: {}, 分辨率: {}",
                inputPath, outputUrl, resolution);
        return ffmpegUtil.startLiveStream(inputPath, outputUrl, resolution);
    }

    @Override
    public boolean stopLiveStream(String outputUrl) {
        log.info("停止直播推流 - 输出地址: {}", outputUrl);
        return ffmpegUtil.stopLiveStream(outputUrl);
    }

    @Override
    public boolean isStreamRunning(String outputUrl) {
        try {
            // 使用pgrep检查是否有对应的FFmpeg进程在运行
            String checkCommand = String.format(
                    "pgrep -f \"ffmpeg.*%s\"",
                    outputUrl.replace("/", "\\/")
            );

            Process process = Runtime.getRuntime().exec(new String[]{"sh", "-c", checkCommand});
            BufferedReader reader = new BufferedReader(
                    new InputStreamReader(process.getInputStream())
            );

            String line = reader.readLine();
            int exitCode = process.waitFor();

            return line != null && !line.trim().isEmpty();

        } catch (Exception e) {
            log.error("检查FFmpeg进程状态异常", e);
            return false;
        }
    }

    @Override
    public String getStreamStatus(String outputUrl) {
        boolean isRunning = isStreamRunning(outputUrl);

        if (isRunning) {
            try {
                // 获取详细的进程信息
                String infoCommand = String.format(
                        "ps -p $(pgrep -f \"ffmpeg.*%s\") -o pid,etime,pcpu,pmem --no-headers",
                        outputUrl.replace("/", "\\/")
                );

                Process process = Runtime.getRuntime().exec(new String[]{"sh", "-c", infoCommand});
                BufferedReader reader = new BufferedReader(
                        new InputStreamReader(process.getInputStream())
                );

                String processInfo = reader.readLine();
                if (processInfo != null) {
                    return "运行中 - " + processInfo.trim();
                } else {
                    return "运行中";
                }

            } catch (Exception e) {
                log.error("获取FFmpeg进程详细信息异常", e);
                return "运行中（详细信息获取失败）";
            }
        } else {
            return "未运行";
        }
    }
}
