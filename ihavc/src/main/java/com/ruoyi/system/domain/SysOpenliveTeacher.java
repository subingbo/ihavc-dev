package com.ruoyi.system.domain;

import java.util.Date;
import com.fasterxml.jackson.annotation.JsonFormat;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;

/**
 * 开放日直播间和老师的关联表对象 sys_openLive_teacher
 * 
 * @author ruoyi
 * @date 2026-02-08
 */
public class SysOpenliveTeacher extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 开放日直播id */
    private Long openLiveId;

    /** 老师id */
    private Long teacherId;

    /** 排队人数 */
    @Excel(name = "排队人数")
    private Long lineLength;

    /** 直播链接 */
    @Excel(name = "直播链接")
    private String liveUrl;

    /** 观看人数 */
    @Excel(name = "观看人数")
    private String viewerCount;

    /** 最大观看人数限制 */
    @Excel(name = "最大观看人数限制")
    private String maxViewers;

    /** 直播描述 */
    @Excel(name = "直播描述")
    private String description;

    /** 开始时间 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "开始时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date startTime;

    /** 结束时间 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "结束时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date endTime;

    /** 状态(0 下线,1 忙碌,2 在线) */
    @Excel(name = "状态(0 下线,1 忙碌,2 在线)")
    private String status;

    public void setOpenLiveId(Long openLiveId) 
    {
        this.openLiveId = openLiveId;
    }

    public Long getOpenLiveId() 
    {
        return openLiveId;
    }

    public void setTeacherId(Long teacherId) 
    {
        this.teacherId = teacherId;
    }

    public Long getTeacherId() 
    {
        return teacherId;
    }

    public void setLineLength(Long lineLength) 
    {
        this.lineLength = lineLength;
    }

    public Long getLineLength() 
    {
        return lineLength;
    }

    public void setLiveUrl(String liveUrl) 
    {
        this.liveUrl = liveUrl;
    }

    public String getLiveUrl() 
    {
        return liveUrl;
    }

    public void setViewerCount(String viewerCount) 
    {
        this.viewerCount = viewerCount;
    }

    public String getViewerCount() 
    {
        return viewerCount;
    }

    public void setMaxViewers(String maxViewers) 
    {
        this.maxViewers = maxViewers;
    }

    public String getMaxViewers() 
    {
        return maxViewers;
    }

    public void setDescription(String description) 
    {
        this.description = description;
    }

    public String getDescription() 
    {
        return description;
    }

    public void setStartTime(Date startTime) 
    {
        this.startTime = startTime;
    }

    public Date getStartTime() 
    {
        return startTime;
    }

    public void setEndTime(Date endTime) 
    {
        this.endTime = endTime;
    }

    public Date getEndTime() 
    {
        return endTime;
    }

    public void setStatus(String status) 
    {
        this.status = status;
    }

    public String getStatus() 
    {
        return status;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this, ToStringStyle.MULTI_LINE_STYLE)
            .append("openLiveId", getOpenLiveId())
            .append("teacherId", getTeacherId())
            .append("lineLength", getLineLength())
            .append("liveUrl", getLiveUrl())
            .append("viewerCount", getViewerCount())
            .append("maxViewers", getMaxViewers())
            .append("description", getDescription())
            .append("createTime", getCreateTime())
            .append("updateTime", getUpdateTime())
            .append("createBy", getCreateBy())
            .append("updateBy", getUpdateBy())
            .append("startTime", getStartTime())
            .append("endTime", getEndTime())
            .append("status", getStatus())
            .toString();
    }
}
