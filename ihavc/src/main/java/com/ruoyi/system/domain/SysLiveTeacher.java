package com.ruoyi.system.domain;

import java.util.List;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;

/**
 * 宣讲会直播间和院校老师的关联表对象 sys_live_teacher
 * 
 * @author ruoyi
 * @date 2025-12-22
 */
public class SysLiveTeacher extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 宣讲会直播间id */
    private Long liveId;

    /** 直播间老师id */
    private Long teacherId;

    /** 院校老师信息 */
    private List<SysUniversityTeacher> sysUniversityTeacherList;

    public void setLiveId(Long liveId) 
    {
        this.liveId = liveId;
    }

    public Long getLiveId() 
    {
        return liveId;
    }

    public void setTeacherId(Long teacherId) 
    {
        this.teacherId = teacherId;
    }

    public Long getTeacherId() 
    {
        return teacherId;
    }

    public List<SysUniversityTeacher> getSysUniversityTeacherList()
    {
        return sysUniversityTeacherList;
    }

    public void setSysUniversityTeacherList(List<SysUniversityTeacher> sysUniversityTeacherList)
    {
        this.sysUniversityTeacherList = sysUniversityTeacherList;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this, ToStringStyle.MULTI_LINE_STYLE)
            .append("liveId", getLiveId())
            .append("teacherId", getTeacherId())
            .append("sysUniversityTeacherList", getSysUniversityTeacherList())
            .toString();
    }
}
