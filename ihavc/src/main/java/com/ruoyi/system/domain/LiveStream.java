package com.ruoyi.system.domain;

import java.time.LocalDateTime;
import java.util.Date;
import com.fasterxml.jackson.annotation.JsonFormat;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;
import lombok.Data;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;

/**
 * 直播流信息对象 live_stream
 * 
 * @author ruoyi
 * @date 2025-11-28
 */

@Data
public class LiveStream extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** $column.columnComment */
    private Long id;

    /** 直播间ID */
    @Excel(name = "直播间ID")
    private Long roomId;

    /** 流ID */
    @Excel(name = "流ID")
    private String streamId;

    /** 协议类型 */
    @Excel(name = "协议类型")
    private String protocol;

    /** 码率 */
    @Excel(name = "码率")
    private Long bitrate;

    /** 分辨率 */
    @Excel(name = "分辨率")
    private String resolution;

    /** 状态：0未启动 1活跃 2已结束 */
    @Excel(name = "状态：0未启动 1活跃 2已结束")
    private Long status;

    /** $column.columnComment */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    @Excel(name = "${comment}", readConverterExp = "$column.readConverterExp()")
    private LocalDateTime createdAt;

    /** $column.columnComment */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    @Excel(name = "${comment}", readConverterExp = "$column.readConverterExp()")
    private LocalDateTime updatedAt;

    /** 开播时间 */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private LocalDateTime startTime;

    /** 结束时间 */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private LocalDateTime endTime;

    @Override
    public String toString() {
        return new ToStringBuilder(this, ToStringStyle.MULTI_LINE_STYLE)
            .append("id", getId())
            .append("roomId", getRoomId())
            .append("streamId", getStreamId())
            .append("protocol", getProtocol())
            .append("bitrate", getBitrate())
            .append("resolution", getResolution())
            .append("status", getStatus())
            .append("createdAt", getCreatedAt())
            .append("updatedAt", getUpdatedAt())
            .toString();
    }
}
