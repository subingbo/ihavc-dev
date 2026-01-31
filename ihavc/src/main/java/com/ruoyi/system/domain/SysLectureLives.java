package com.ruoyi.system.domain;

import java.util.Date;
import com.fasterxml.jackson.annotation.JsonFormat;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;

/**
 * 查询中学宣讲会的直播间对象 sys_lecture_lives
 * 
 * @author ruoyi
 * @date 2025-12-17
 */
public class SysLectureLives extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 直播id */
    private Long id;

    /** 所属中学id */
    @Excel(name = "所属中学id")
    private Long middleSchoolId;

    /** 宣讲会id */
    @Excel(name = "宣讲会id")
    private Long lectureId;

    /** 审核状态(0未报名 1审核中 2已同意 3已拒绝 4已取消) */
    @Excel(name = "审核状态")
    private String auditStatus;

    /** 直播院校id */
    @Excel(name = "直播院校id")
    private Long universityId;

    /** 直播院校名称 */
    @Excel(name = "直播院校名称")
    private String universityName;

    /** 直播标题 */
    @Excel(name = "直播标题")
    private String liveTitle;

    /** 直播主题 */
    @Excel(name = "直播主题")
    private String liveTopic;

    /** 主讲人（如清华大学招生办等） */
    @Excel(name = "主讲人", readConverterExp = "如=清华大学招生办等")
    private String lecturer;

    /** 直播时间 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "直播时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date liveTime;

    /** 直播状态 */
    @Excel(name = "直播状态")
    private String status;

    /** 排队人数 */
    @Excel(name = "排队人数")
    private Long lineLength;

    /** 直播链接 */
    @Excel(name = "直播链接")
    private String liveUrl;

    /** 观看人数 */
    @Excel(name = "观看人数")
    private Long viewerCount;

    /** 最大观看人数限制 */
    @Excel(name = "最大观看人数限制")
    private Long maxViewers;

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

    public void setId(Long id) 
    {
        this.id = id;
    }

    public Long getId() 
    {
        return id;
    }

    public void setMiddleSchoolId(Long middleSchoolId) 
    {
        this.middleSchoolId = middleSchoolId;
    }

    public Long getMiddleSchoolId() 
    {
        return middleSchoolId;
    }

    public void setLectureId(Long lectureId) 
    {
        this.lectureId = lectureId;
    }

    public Long getLectureId() 
    {
        return lectureId;
    }

    public void setAuditStatus(String auditStatus) 
    {
        this.auditStatus = auditStatus;
    }

    public String getAuditStatus() 
    {
        return auditStatus;
    }

    public void setUniversityId(Long universityId) 
    {
        this.universityId = universityId;
    }

    public Long getUniversityId() 
    {
        return universityId;
    }

    public void setUniversityName(String universityName) 
    {
        this.universityName = universityName;
    }

    public String getUniversityName() 
    {
        return universityName;
    }

    public void setLiveTitle(String liveTitle) 
    {
        this.liveTitle = liveTitle;
    }

    public String getLiveTitle() 
    {
        return liveTitle;
    }

    public void setLiveTopic(String liveTopic) 
    {
        this.liveTopic = liveTopic;
    }

    public String getLiveTopic() 
    {
        return liveTopic;
    }

    public void setLecturer(String lecturer) 
    {
        this.lecturer = lecturer;
    }

    public String getLecturer() 
    {
        return lecturer;
    }

    public void setLiveTime(Date liveTime) 
    {
        this.liveTime = liveTime;
    }

    public Date getLiveTime() 
    {
        return liveTime;
    }

    public void setStatus(String status) 
    {
        this.status = status;
    }

    public String getStatus() 
    {
        return status;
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

    public void setViewerCount(Long viewerCount) 
    {
        this.viewerCount = viewerCount;
    }

    public Long getViewerCount() 
    {
        return viewerCount;
    }

    public void setMaxViewers(Long maxViewers) 
    {
        this.maxViewers = maxViewers;
    }

    public Long getMaxViewers() 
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

    @Override
    public String toString() {
        return new ToStringBuilder(this, ToStringStyle.MULTI_LINE_STYLE)
            .append("id", getId())
            .append("middleSchoolId", getMiddleSchoolId())
            .append("lectureId", getLectureId())
            .append("auditStatus", getAuditStatus())
            .append("universityId", getUniversityId())
            .append("universityName", getUniversityName())
            .append("liveTitle", getLiveTitle())
            .append("liveTopic", getLiveTopic())
            .append("lecturer", getLecturer())
            .append("liveTime", getLiveTime())
            .append("status", getStatus())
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
            .toString();
    }
}
