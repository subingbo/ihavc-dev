package com.ruoyi.system.service.impl;

import com.ruoyi.framework.manager.factory.StreamEngineFactory;
import com.ruoyi.system.service.StreamEngine;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

@Slf4j
@Service
public class OldLiveStreamService {

    private final StreamEngineFactory engineFactory;
    private final ConcurrentHashMap<String, String> activeStreams = new ConcurrentHashMap<>();

    @Value("${nginx.http.url:http://localhost:8080/live}")
    private String nginxHttpUrl;

    public OldLiveStreamService(StreamEngineFactory engineFactory) {
        this.engineFactory = engineFactory;
    }

    /**
     * 开始直播（可选择推流引擎）
     */
    public boolean startLive(String engineType, String streamKey,
                             String videoSource, String resolution) {
        try {
            StreamEngine engine = engineFactory.getEngine(engineType);
            boolean success = engine.startStream(streamKey, videoSource, resolution);

            if (success) {
                activeStreams.put(streamKey, engineType);
                log.info("直播流启动成功 - 引擎: {}, 流密钥: {}", engineType, streamKey);
            }

            return success;
        } catch (Exception e) {
            log.error("启动直播流失败", e);
            return false;
        }
    }

    /**
     * 停止直播
     */
    public boolean stopLive(String streamKey) {
        try {
            String engineType = activeStreams.get(streamKey);
            if (engineType == null) {
                log.warn("直播流不存在: {}", streamKey);
                return false;
            }

            StreamEngine engine = engineFactory.getEngine(engineType);
            boolean success = engine.stopStream(streamKey);

            if (success) {
                activeStreams.remove(streamKey);
                log.info("直播流停止成功: {}", streamKey);
            }

            return success;
        } catch (Exception e) {
            log.error("停止直播流失败", e);
            return false;
        }
    }

    /**
     * 检查直播流是否活跃
     */
    public boolean isStreamActive(String streamKey) {
        return activeStreams.containsKey(streamKey);
    }

    /**
     * 获取所有活跃的流（可选）
     */
    public Map<String, String> getActiveStreams() {
        return new HashMap<>(activeStreams);
    }

    /**
     * 获取播放地址
     */
    public String getPlayUrl(String streamKey, String format) {
        if ("flv".equalsIgnoreCase(format)) {
            return String.format("%s/%s.flv", nginxHttpUrl, streamKey);
        } else if ("hls".equalsIgnoreCase(format)) {
            return String.format("%s/%s.m3u8", nginxHttpUrl, streamKey);
        } else {
            return String.format("%s/%s.flv", nginxHttpUrl, streamKey);
        }
    }

    /**
     * 获取可用的推流引擎列表
     */
    public String[] getAvailableEngines() {
        return engineFactory.getAvailableEngines();
    }
}