package com.ruoyi.system.service;

import java.util.Map;

/**
 * 直播流管理服务接口
 * 提供更上层的直播业务逻辑封装
 */
public interface LiveStreamManagerService {

    /**
     * 创建直播流
     *
     * @param streamKey 流密钥（唯一标识）
     * @param videoSource 视频源（文件路径、设备路径或RTSP流）
     * @param resolution 分辨率
     * @param userId 用户ID（用于权限管理）
     * @return 推流是否成功
     */
    boolean createLiveStream(String streamKey, String videoSource,
                             String resolution, String userId);

    /**
     * 停止直播流
     *
     * @param streamKey 流密钥
     * @param userId 用户ID（用于权限验证）
     * @return 停止是否成功
     */
    boolean stopLiveStream(String streamKey, String userId);

    /**
     * 获取直播流信息
     *
     * @param streamKey 流密钥
     * @return 流信息Map
     */
    Map<String, Object> getStreamInfo(String streamKey);

    /**
     * 获取直播播放地址
     *
     * @param streamKey 流密钥
     * @param format 播放格式（flv、hls等）
     * @return 播放地址
     */
    String getPlayUrl(String streamKey, String format);

    /**
     * 检查直播流状态
     *
     * @param streamKey 流密钥
     * @return 状态信息
     */
    Map<String, Object> checkStreamStatus(String streamKey);

    /**
     * 获取所有活跃的直播流
     *
     * @return 活跃流列表
     */
    Map<String, Object> getActiveStreams();
}