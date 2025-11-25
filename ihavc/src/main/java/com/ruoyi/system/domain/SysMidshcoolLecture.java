package com.ruoyi.system.domain;

import java.time.LocalDate;
import java.util.Date;
import com.fasterxml.jackson.annotation.JsonFormat;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;

/**
 * 中学在线咨询会信息对象 sys_midshcool_lecture
 * 
 * @author ruoyi
 * @date 2025-11-18
 */
public class SysMidshcoolLecture extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 中学在线咨询ID */
    private Long id;

    /** 中学名 */
    @Excel(name = "中学名")
    private String schoolName;

    /** 中学logo */
    @Excel(name = "中学logo")
    private String schoolLogo;

    /** 中学在线咨询主题 */
    @Excel(name = "中学在线咨询主题")
    private String lectureTheme;

    /** 开始时间 */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    @Excel(name = "开始时间", width = 30, dateFormat = "yyyy-MM-dd HH:mm")
    private Date startTime;

    /** 结束时间 */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    @Excel(name = "结束时间", width = 30, dateFormat = "yyyy-MM-dd HH:mm")
    private Date endTime;

    /** 中学在线咨询会状态 */
    @Excel(name = "中学在线咨询会状态")
    private String status;

    /** 中学所在城市 */
    @Excel(name = "中学所在城市")
    private String city;

    /** 中学类型 */
    @Excel(name = "中学类型")
    private String schoolType;

    /** 办学性质 */
    @Excel(name = "办学性质")
    private String nature;

    /** 学校等级 */
    @Excel(name = "学校等级")
    private String level;

    public void setId(Long id) 
    {
        this.id = id;
    }

    public Long getId() 
    {
        return id;
    }

    public void setSchoolName(String schoolName) 
    {
        this.schoolName = schoolName;
    }

    public String getSchoolName() 
    {
        return schoolName;
    }

    public void setSchoolLogo(String schoolLogo) 
    {
        this.schoolLogo = schoolLogo;
    }

    public String getSchoolLogo() 
    {
        return schoolLogo;
    }

    public void setLectureTheme(String lectureTheme) 
    {
        this.lectureTheme = lectureTheme;
    }

    public String getLectureTheme() 
    {
        return lectureTheme;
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

    public void setCity(String city) 
    {
        this.city = city;
    }

    public String getCity() 
    {
        return city;
    }

    public void setSchoolType(String schoolType) 
    {
        this.schoolType = schoolType;
    }

    public String getSchoolType() 
    {
        return schoolType;
    }

    public void setNature(String nature) 
    {
        this.nature = nature;
    }

    public String getNature() 
    {
        return nature;
    }

    public void setLevel(String level) 
    {
        this.level = level;
    }

    public String getLevel() 
    {
        return level;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this, ToStringStyle.MULTI_LINE_STYLE)
            .append("id", getId())
            .append("schoolName", getSchoolName())
            .append("schoolLogo", getSchoolLogo())
            .append("lectureTheme", getLectureTheme())
            .append("startTime", getStartTime())
            .append("endTime", getEndTime())
            .append("status", getStatus())
            .append("city", getCity())
            .append("schoolType", getSchoolType())
            .append("nature", getNature())
            .append("level", getLevel())
            .toString();
    }
}
