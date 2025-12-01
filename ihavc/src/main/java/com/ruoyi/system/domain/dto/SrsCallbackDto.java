package com.ruoyi.system.domain.dto;

import com.ruoyi.common.core.domain.BaseEntity;
import lombok.Data;
import lombok.EqualsAndHashCode;

/**
 * SRS回调DTO
 * 用于接收SRS服务器的各种回调请求参数
 */
@Data
@EqualsAndHashCode
public class SrsCallbackDto extends BaseEntity{

    /**
     * 服务器ID
     */
    private String srs_id;

    /**
     * SRS版本
     */
    private String srs_version;

    /**
     * SRS进程PID
     */
    private String srs_pid;

    /**
     * 客户端ID
     */
    private String client_id;

    /**
     * 服务名称（如：live）
     */
    private String app;

    /**
     * 流名称
     */
    private String stream;

    /**
     * 推流URL参数
     */
    private String param;

    /**
     * 推流IP地址
     */
    private String ip;

    /**
     * 虚拟主机
     */
    private String vhost;

    /**
     * TCP会话ID
     */
    private String tcUrl;

    /**
     * 页面URL
     */
    private String pageUrl;

    /**
     * 动作类型（publish/play等）
     */
    private String action;

    /**
     * DVR录制文件名
     */
    private String file;

    /**
     * 录制文件大小（字节）
     */
    private Long fileSize;

    /**
     * 录制时长（秒）
     */
    private Double duration;

    /**
     * 客户端查询参数（从param中解析的token）
     * 非SRS原始参数，需要从param中解析
     */
    private String token;

    /**
     * 过期时间（从param中解析的expire）
     * 非SRS原始参数，需要从param中解析
     */
    private String expire;

    /**
     * 回调时间戳
     */
    private Long timestamp;

    /**
     * 默认构造函数
     */
    public SrsCallbackDto() {
        this.timestamp = System.currentTimeMillis();
    }

    /**
     * 获取完整的流密钥（app/stream）
     */
    public String getFullStreamKey() {
        return app + "/" + stream;
    }

    /**
     * 判断是否为推流回调
     */
    public boolean isPublishAction() {
        return "publish".equals(action);
    }

    /**
     * 判断是否为播放回调
     */
    public boolean isPlayAction() {
        return "play".equals(action);
    }

    /**
     * 判断是否为停止推流回调
     */
    public boolean isUnpublishAction() {
        return "unpublish".equals(action);
    }

    /**
     * 判断是否为DVR回调
     */
    public boolean isDvrAction() {
        return "on_dvr".equals(action);
    }
}