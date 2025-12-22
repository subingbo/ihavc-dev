package com.ruoyi.system.domain;

import java.util.List;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;

/**
 * 院校老师对象 sys_university_teacher
 * 
 * @author ruoyi
 * @date 2025-12-02
 */
public class SysUniversityTeacher extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 老师id */
    private Long teacherId;

    /** 学院id */
    @Excel(name = "学院id")
    private Long collegeId;

    /** 院校id */
    @Excel(name = "院校id")
    private Long universityId;

    /** 老师名称 */
    @Excel(name = "老师名称")
    private String teacherName;

    /** 老师职位 */
    @Excel(name = "老师职位")
    private String teacherPosition;

    /** 老师的领域 */
    @Excel(name = "老师的领域")
    private String teacherField;

    /** 老师状态（已离线，在线，忙碌） */
    @Excel(name = "老师状态", readConverterExp = "已=离线，在线，忙碌")
    private String status;

    /** 直播间ID列表（用于批量关联，非数据库字段） */
    private List<Long> liveIds;

    public void setTeacherId(Long teacherId) 
    {
        this.teacherId = teacherId;
    }

    public Long getTeacherId() 
    {
        return teacherId;
    }

    public void setCollegeId(Long collegeId) 
    {
        this.collegeId = collegeId;
    }

    public Long getCollegeId() 
    {
        return collegeId;
    }

    public void setUniversityId(Long universityId) 
    {
        this.universityId = universityId;
    }

    public Long getUniversityId() 
    {
        return universityId;
    }

    public void setTeacherName(String teacherName) 
    {
        this.teacherName = teacherName;
    }

    public String getTeacherName() 
    {
        return teacherName;
    }

    public void setTeacherPosition(String teacherPosition) 
    {
        this.teacherPosition = teacherPosition;
    }

    public String getTeacherPosition() 
    {
        return teacherPosition;
    }

    public void setTeacherField(String teacherField) 
    {
        this.teacherField = teacherField;
    }

    public String getTeacherField() 
    {
        return teacherField;
    }

    public void setStatus(String status) 
    {
        this.status = status;
    }

    public String getStatus() 
    {
        return status;
    }

    public void setLiveIds(List<Long> liveIds)
    {
        this.liveIds = liveIds;
    }

    public List<Long> getLiveIds()
    {
        return liveIds;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this, ToStringStyle.MULTI_LINE_STYLE)
            .append("teacherId", getTeacherId())
            .append("collegeId", getCollegeId())
            .append("universityId", getUniversityId())
            .append("teacherName", getTeacherName())
            .append("teacherPosition", getTeacherPosition())
            .append("teacherField", getTeacherField())
            .append("status", getStatus())
            .append("createTime", getCreateTime())
            .append("createBy", getCreateBy())
            .append("updateTime", getUpdateTime())
            .append("updateBy", getUpdateBy())
            .toString();
    }
}
