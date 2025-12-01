package com.ruoyi.system.service;

/**
 * 推流引擎统一接口
 * 支持FFmpeg、OBS等多种推流方式
 */
public interface StreamEngine {

    /**
     * 开始推流
     */
    boolean startStream(String streamKey, String videoSource, String resolution);

    /**
     * 停止推流
     */
    boolean stopStream(String streamKey);

    /**
     * 检查推流状态
     */
    boolean isStreaming(String streamKey);

    /**
     * 获取引擎类型
     */
    String getEngineType();
}
