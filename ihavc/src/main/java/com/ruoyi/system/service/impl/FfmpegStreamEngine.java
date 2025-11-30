package com.ruoyi.system.service.impl;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import com.ruoyi.common.utils.FfmpegUtil;
import com.ruoyi.system.service.StreamEngine;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Service("ffmpegEngine")
public class FfmpegStreamEngine implements StreamEngine {

    private final FfmpegUtil ffmpegUtil;

    @Value("${nginx.rtmp.url:rtmp://localhost:1935/live}")
    private String nginxRtmpUrl;

    public FfmpegStreamEngine(FfmpegUtil ffmpegUtil) {
        this.ffmpegUtil = ffmpegUtil;
    }

//    @Override
//    public boolean startStream(String streamKey, String videoSource, String resolution) {
//        try {
//            String outputUrl = nginxRtmpUrl + "/" + streamKey;
//            String inputSource = videoSource.startsWith("rtsp://") ? videoSource :
//                    "video=" + videoSource;
//
//            log.info("FFmpeg开始推流: {} -> {}", inputSource, outputUrl);
//            return ffmpegUtil.startLiveStream(inputSource, outputUrl, resolution);
//        } catch (Exception e) {
//            log.error("FFmpeg推流失败", e);
//            return false;
//        }
//    }

//    @Override
//    public boolean startStream(String streamKey, String videoSource, String resolution) {
//        try {
//            log.info("=== 开始调试 startStream 方法 ===");
//
//            String outputUrl = nginxRtmpUrl + "/" + streamKey;
//
//            // 使用测试源代替真实摄像头
//            String inputSource;
//            if (videoSource.startsWith("rtsp://")) {
//                inputSource = videoSource;
//            } else if (videoSource.equals("/dev/video0")) {
//                // 使用FFmpeg测试源
//                inputSource = "lavfi testsrc=size=" + resolution + ":rate=30";
//                log.info("使用测试源: {}", inputSource);
//            } else {
//                inputSource = "video=" + videoSource;
//            }
//
//            log.info("最终输入源: {}", inputSource);
//            log.info("输出URL: {}", outputUrl);
//
//            boolean result = ffmpegUtil.startLiveStream(inputSource, outputUrl, resolution);
//            log.info("推流结果: {}", result);
//
//            return result;
//        } catch (Exception e) {
//            log.error("FFmpeg推流失败", e);
//            return false;
//        }
//    }

    @Override
    public boolean startStream(String streamKey, String videoSource, String resolution) {
        try {
            log.info("开始推流 - 流密钥: {}, 输入源: {}, 分辨率: {}", streamKey, videoSource, resolution);

            // 使用容器名而不是localhost（关键修改）
            String outputUrl = "rtmp://nginx_live:1935/live/" + streamKey;

            // 强制使用测试源，避免摄像头问题
            String inputSource = "lavfi testsrc=size=" + resolution + ":rate=30";

            log.info("推流参数 - 输入: {}, 输出: {}", inputSource, outputUrl);

            return ffmpegUtil.startLiveStream(inputSource, outputUrl, resolution);

        } catch (Exception e) {
            log.error("推流失败", e);
            return false;
        }
    }

    @Override
    public boolean stopStream(String streamKey) {
        try {
            String outputUrl = nginxRtmpUrl + "/" + streamKey;
            log.info("FFmpeg停止推流: {}", outputUrl);
            return ffmpegUtil.stopLiveStream(outputUrl);
        } catch (Exception e) {
            log.error("FFmpeg停止推流失败", e);
            return false;
        }
    }

    @Override
    public boolean isStreaming(String streamKey) {
        // 检查FFmpeg进程是否存在
        String outputUrl = nginxRtmpUrl + "/" + streamKey;
        String command = String.format("pgrep -f \"ffmpeg.*%s\"", outputUrl.replace("/", "\\/"));

        try {
            Process process = Runtime.getRuntime().exec(new String[]{"sh", "-c", command});
            int exitCode = process.waitFor();
            return exitCode == 0;
        } catch (Exception e) {
            return false;
        }
    }

    @Override
    public String getEngineType() {
        return "ffmpeg";
    }
}