package com.ruoyi.system.domain.dto;

/**
 * 教师基本信息DTO
 * 
 * @author ruoyi
 * @date 2026-02-03
 */
public class TeacherBasicInfo
{
    /** 教师ID（必需） */
    private Long teacherId;
    
    /** 教师姓名（可选） */
    private String teacherName;
    
    /** 学院ID（可选） */
    private Long collegeId;
    
    /** 院校ID（可选） */
    private Long universityId;

    public Long getTeacherId()
    {
        return teacherId;
    }

    public void setTeacherId(Long teacherId)
    {
        this.teacherId = teacherId;
    }

    public String getTeacherName()
    {
        return teacherName;
    }

    public void setTeacherName(String teacherName)
    {
        this.teacherName = teacherName;
    }

    public Long getCollegeId()
    {
        return collegeId;
    }

    public void setCollegeId(Long collegeId)
    {
        this.collegeId = collegeId;
    }

    public Long getUniversityId()
    {
        return universityId;
    }

    public void setUniversityId(Long universityId)
    {
        this.universityId = universityId;
    }
}