package com.ruoyi.system.domain;

import java.time.LocalDateTime;
import java.util.Date;
import com.fasterxml.jackson.annotation.JsonFormat;
import com.ruoyi.common.annotation.CreateTime;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.annotation.UpdateTime;
import com.ruoyi.common.core.domain.BaseEntity;
import lombok.Data;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;

/**
 * 直播间信息对象 live_room
 *
 * @author ruoyi
 * @date 2025-12-02
 */

@Data
public class LiveRoom extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** $column.columnComment */
    private Long id;

    /** 直播标题 */
    @Excel(name = "直播标题")
    private String title;

    /** 封面URL */
    @Excel(name = "封面URL")
    private String coverUrl;

    /** 主播用户ID */
    @Excel(name = "主播用户ID")
    private Long userId;

    /** 推流密钥 */
    @Excel(name = "推流密钥")
    private String streamKey;

    /** 推流地址 */
    @Excel(name = "推流地址")
    private String streamUrl;

    /** HLS播放地址 */
    @Excel(name = "HLS播放地址")
    private String hlsUrl;

    /** HTTP-FLV播放地址 */
    @Excel(name = "HTTP-FLV播放地址")
    private String flvUrl;

    /** 状态：0未开播 1直播中 2直播结束 */
    @Excel(name = "状态：0未开播 1直播中 2直播结束")
    private Long status;

    /** 观看人数 */
    @Excel(name = "观看人数")
    private Long viewCount;

    /** 点赞数 */
    @Excel(name = "点赞数")
    private Long likeCount;

    /** 开播时间 */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    @Excel(name = "开播时间", width = 30, dateFormat = "yyyy-MM-dd HH:mm:ss")
    private LocalDateTime startTime;

    /** 结束时间 */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    @Excel(name = "结束时间", width = 30, dateFormat = "yyyy-MM-dd HH:mm:ss")
    private LocalDateTime endTime;

    /** $column.columnComment */
    @CreateTime
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    @Excel(name = "${comment}", readConverterExp = "$column.readConverterExp()")
    private LocalDateTime createdAt;

    /** $column.columnComment */
    @UpdateTime
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    @Excel(name = "${comment}", readConverterExp = "$column.readConverterExp()")
    private LocalDateTime updatedAt;

    /** 院校名称 */
    @Excel(name = "院校名称")
    private String universityName;

    /** 院校id */
    @Excel(name = "院校id")
    private Long universityId;


    @Override
    public String toString() {
        return new ToStringBuilder(this, ToStringStyle.MULTI_LINE_STYLE)
                .append("id", getId())
                .append("title", getTitle())
                .append("coverUrl", getCoverUrl())
                .append("userId", getUserId())
                .append("streamKey", getStreamKey())
                .append("streamUrl", getStreamUrl())
                .append("hlsUrl", getHlsUrl())
                .append("flvUrl", getFlvUrl())
                .append("status", getStatus())
                .append("viewCount", getViewCount())
                .append("likeCount", getLikeCount())
                .append("startTime", getStartTime())
                .append("endTime", getEndTime())
                .append("createdAt", getCreatedAt())
                .append("updatedAt", getUpdatedAt())
                .append("universityName", getUniversityName())
                .append("universityId", getUniversityId())
                .append("createTime", getCreateTime())
                .append("createBy", getCreateBy())
                .append("updateTime", getUpdateTime())
                .append("updateBy", getUpdateBy())
                .toString();
    }
}