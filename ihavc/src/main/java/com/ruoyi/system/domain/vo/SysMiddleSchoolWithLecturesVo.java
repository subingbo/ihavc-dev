package com.ruoyi.system.domain.vo;

import java.util.List;
import com.ruoyi.system.domain.SysMiddleSchool;
import com.ruoyi.system.domain.SysMidshcoolLecture;

/**
 * 中学信息及其宣讲会列表视图对象
 * 
 * @author ihavc
 * @date 2026-01-29
 */
public class SysMiddleSchoolWithLecturesVo
{
    /** 中学基本信息 */
    private SysMiddleSchool school;
    
    /** 中学宣讲会列表 */
    private List<SysMidshcoolLecture> lectures;

    public SysMiddleSchool getSchool() 
    {
        return school;
    }

    public void setSchool(SysMiddleSchool school) 
    {
        this.school = school;
    }

    public List<SysMidshcoolLecture> getLectures() 
    {
        return lectures;
    }

    public void setLectures(List<SysMidshcoolLecture> lectures) 
    {
        this.lectures = lectures;
    }
}