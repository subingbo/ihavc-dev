package com.ruoyi.system.domain.dto;

import java.util.List;

/**
 * 开放日教师指派DTO
 * 
 * @author ruoyi
 * @date 2026-02-03
 */
public class OpenDayTeacherAssignDto
{
    /** 开放日ID（必需） */
    private Long openId;
    
    /** 教师基本信息列表 */
    private List<TeacherBasicInfo> teachers;

    public Long getOpenId()
    {
        return openId;
    }

    public void setOpenId(Long openId)
    {
        this.openId = openId;
    }

    public List<TeacherBasicInfo> getTeachers()
    {
        return teachers;
    }

    public void setTeachers(List<TeacherBasicInfo> teachers)
    {
        this.teachers = teachers;
    }
}