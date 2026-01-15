package com.ruoyi.system.domain;

import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;

/**
 * 院校报名中学宣讲会的状态表对象 sys_university_lecture_status
 * 
 * @author ruoyi
 * @date 2025-12-27
 */
public class SysUniversityLectureStatus extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 院校直播间id */
    private Long liveId;

    /** 中学宣讲会id */
    private Long lectureId;

    /** 院校报名中学宣讲会的状态(0 未报名 1 审核中 2 同意 3 拒绝) */
    @Excel(name = "院校报名中学宣讲会的状态(0 未报名 1 审核中 2 同意 3 拒绝)")
    private String status;

    public void setLiveId(Long liveId) 
    {
        this.liveId = liveId;
    }

    public Long getLiveId() 
    {
        return liveId;
    }

    public void setLectureId(Long lectureId) 
    {
        this.lectureId = lectureId;
    }

    public Long getLectureId() 
    {
        return lectureId;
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
            .append("liveId", getLiveId())
            .append("lectureId", getLectureId())
            .append("status", getStatus())
            .append("createTime", getCreateTime())
            .append("updateTime", getUpdateTime())
            .append("createBy", getCreateBy())
            .append("updateBy", getUpdateBy())
            .toString();
    }
}
