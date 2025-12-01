package com.ruoyi.system.service;

/**
 * FFmpeg操作服务接口
 * 定义直播推流相关的核心操作方法
 */
public interface FfmpegService {

    /**
     * 执行FFmpeg命令
     *
     * @param command FFmpeg命令字符串
     * @return 执行是否成功
     */
    boolean executeCommand(String command);

    /**
     * 开始直播推流
     *
     * @param inputPath 输入源路径（文件路径、设备路径或RTSP流地址）
     * @param outputUrl 推流目标地址（RTMP地址）
     * @param resolution 视频分辨率（如：1280x720）
     * @return 推流是否成功启动
     */
    boolean startLiveStream(String inputPath, String outputUrl, String resolution);

    /**
     * 停止直播推流
     *
     * @param outputUrl 推流目标地址（用于识别对应的FFmpeg进程）
     * @return 停止是否成功
     */
    boolean stopLiveStream(String outputUrl);

    /**
     * 检查FFmpeg进程是否在运行
     *
     * @param outputUrl 推流目标地址
     * @return 进程是否存在
     */
    boolean isStreamRunning(String outputUrl);

    /**
     * 获取推流状态信息
     *
     * @param outputUrl 推流目标地址
     * @return 状态信息字符串
     */
    String getStreamStatus(String outputUrl);
}