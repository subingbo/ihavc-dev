package com.ruoyi.system.service.impl;

import com.ruoyi.system.service.FfmpegService;
import com.ruoyi.system.service.LiveStreamManagerService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

@Slf4j
@Service
public class LiveStreamManagerServiceImpl implements LiveStreamManagerService {

    private final FfmpegService ffmpegService;

    // 存储活跃的直播流信息
    private final ConcurrentHashMap<String, Map<String, Object>> activeStreams = new ConcurrentHashMap<>();

    @Value("${nginx.rtmp.url:rtmp://192.168.43.102:8002/live}")
    private String nginxRtmpUrl;

    @Value("${nginx.http.url:http://192.168.43.102:8080/live}")
    private String nginxHttpUrl;

    public LiveStreamManagerServiceImpl(FfmpegService ffmpegService) {
        this.ffmpegService = ffmpegService;
    }

    @Override
    public boolean createLiveStream(String streamKey, String videoSource,
                                    String resolution, String userId) {
        try {
            // 检查流是否已存在
            if (activeStreams.containsKey(streamKey)) {
                log.warn("直播流已存在: {}", streamKey);
                return false;
            }

            String outputUrl = nginxRtmpUrl + "/" + streamKey;

            // 开始推流
            boolean success = ffmpegService.startLiveStream(videoSource, outputUrl, resolution);

            if (success) {
                // 记录流信息
                Map<String, Object> streamInfo = new HashMap<>();
                streamInfo.put("streamKey", streamKey);
                streamInfo.put("outputUrl", outputUrl);
                streamInfo.put("userId", userId);
                streamInfo.put("resolution", resolution);
                streamInfo.put("videoSource", videoSource);
                streamInfo.put("startTime", System.currentTimeMillis());
                streamInfo.put("status", "running");

                activeStreams.put(streamKey, streamInfo);
                log.info("直播流创建成功: {}, 用户: {}", streamKey, userId);
                return true;
            } else {
                log.error("直播流创建失败: {}", streamKey);
                return false;
            }

        } catch (Exception e) {
            log.error("创建直播流异常", e);
            return false;
        }
    }

    @Override
    public boolean stopLiveStream(String streamKey, String userId) {
        try {
            Map<String, Object> streamInfo = activeStreams.get(streamKey);
            if (streamInfo == null) {
                log.warn("直播流不存在: {}", streamKey);
                return false;
            }

            // 验证用户权限（简单实现）
            if (!userId.equals(streamInfo.get("userId"))) {
                log.warn("用户无权限停止此直播流: {}, 用户: {}", streamKey, userId);
                return false;
            }

            String outputUrl = (String) streamInfo.get("outputUrl");
            boolean success = ffmpegService.stopLiveStream(outputUrl);

            if (success) {
                // 更新流状态
                streamInfo.put("status", "stopped");
                streamInfo.put("endTime", System.currentTimeMillis());
                log.info("直播流停止成功: {}, 用户: {}", streamKey, userId);
                return true;
            } else {
                log.error("直播流停止失败: {}", streamKey);
                return false;
            }

        } catch (Exception e) {
            log.error("停止直播流异常", e);
            return false;
        }
    }

    @Override
    public Map<String, Object> getStreamInfo(String streamKey) {
        Map<String, Object> streamInfo = activeStreams.get(streamKey);
        if (streamInfo == null) {
            return Map.of("error", "直播流不存在");
        }

        // 返回副本，避免外部修改
        return new HashMap<>(streamInfo);
    }

    @Override
    public String getPlayUrl(String streamKey, String format) {
        if ("flv".equalsIgnoreCase(format)) {
            return String.format("%s/%s.flv", nginxHttpUrl, streamKey);
        } else if ("hls".equalsIgnoreCase(format)) {
            return String.format("%s/%s.m3u8", nginxHttpUrl, streamKey);
        } else {
            return String.format("%s/%s.flv", nginxHttpUrl, streamKey);
        }
    }

    @Override
    public Map<String, Object> checkStreamStatus(String streamKey) {
        Map<String, Object> result = new HashMap<>();
        Map<String, Object> streamInfo = activeStreams.get(streamKey);

        if (streamInfo == null) {
            result.put("exists", false);
            result.put("status", "not_exists");
            return result;
        }

        String outputUrl = (String) streamInfo.get("outputUrl");
        boolean isRunning = ffmpegService.isStreamRunning(outputUrl);
        String detailedStatus = ffmpegService.getStreamStatus(outputUrl);

        result.put("exists", true);
        result.put("streamKey", streamKey);
        result.put("isRunning", isRunning);
        result.put("detailedStatus", detailedStatus);
        result.put("playUrlFlv", getPlayUrl(streamKey, "flv"));
        result.put("playUrlHls", getPlayUrl(streamKey, "hls"));
        result.putAll(streamInfo);

        return result;
    }

    @Override
    public Map<String, Object> getActiveStreams() {
        Map<String, Object> result = new HashMap<>();
        Map<String, Object> streamsStatus = new HashMap<>();

        for (String streamKey : activeStreams.keySet()) {
            streamsStatus.put(streamKey, checkStreamStatus(streamKey));
        }

        result.put("total", activeStreams.size());
        result.put("activeStreams", streamsStatus);
        result.put("timestamp", System.currentTimeMillis());

        return result;
    }
}