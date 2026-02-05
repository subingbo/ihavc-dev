package com.ruoyi.system.domain;

import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;

/**
 * 学院信息对象 sys_college
 * 
 * @author ruoyi
 * @date 2025-12-02
 */
public class SysCollege extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 院校id */
    @Excel(name = "院校id")
    private Long universityId;

    /** 学院id */
    private Long collegeId;

    /** 学院名称 */
    @Excel(name = "学院名称")
    private String collegeName;

    /** 学院邮箱 */
    @Excel(name = "学院邮箱")
    private String collegeEmail;

    /** 学院电话 */
    @Excel(name = "学院电话")
    private String collegePhone;

    /** 学院地址 */
    @Excel(name = "学院地址")
    private String collegeAddress;

    /** 学院官网 */
    @Excel(name = "学院官网")
    private String collegeWebsite;

    /** 学院院长 */
    @Excel(name = "学院院长")
    private String collegeLeader;

    /** 学生数量 */
    @Excel(name = "学生数量")
    private Long studentNumber;

    /** 优势学科 */
    @Excel(name = "优势学科")
    private String advancedSubject;

    /** 学院简介 */
    @Excel(name = "学院简介")
    private String collegeIntroduction;

    /** 院徽图片 */
    @Excel(name = "院徽图片")
    private String logo;


    public void setUniversityId(Long universityId) 
    {
        this.universityId = universityId;
    }

    public Long getUniversityId() 
    {
        return universityId;
    }

    public void setCollegeId(Long collegeId) 
    {
        this.collegeId = collegeId;
    }

    public Long getCollegeId() 
    {
        return collegeId;
    }

    public void setCollegeName(String collegeName) 
    {
        this.collegeName = collegeName;
    }

    public String getCollegeName() 
    {
        return collegeName;
    }

    public void setCollegeEmail(String collegeEmail) 
    {
        this.collegeEmail = collegeEmail;
    }

    public String getCollegeEmail() 
    {
        return collegeEmail;
    }

    public void setCollegePhone(String collegePhone) 
    {
        this.collegePhone = collegePhone;
    }

    public String getCollegePhone() 
    {
        return collegePhone;
    }

    public void setCollegeAddress(String collegeAddress) 
    {
        this.collegeAddress = collegeAddress;
    }

    public String getCollegeAddress() 
    {
        return collegeAddress;
    }

    public void setCollegeWebsite(String collegeWebsite) 
    {
        this.collegeWebsite = collegeWebsite;
    }

    public String getCollegeWebsite() 
    {
        return collegeWebsite;
    }

    public void setCollegeLeader(String collegeLeader) 
    {
        this.collegeLeader = collegeLeader;
    }

    public String getCollegeLeader() 
    {
        return collegeLeader;
    }

    public void setStudentNumber(Long studentNumber) 
    {
        this.studentNumber = studentNumber;
    }

    public Long getStudentNumber() 
    {
        return studentNumber;
    }

    public void setAdvancedSubject(String advancedSubject) 
    {
        this.advancedSubject = advancedSubject;
    }

    public String getAdvancedSubject() 
    {
        return advancedSubject;
    }

    public void setCollegeIntroduction(String collegeIntroduction) 
    {
        this.collegeIntroduction = collegeIntroduction;
    }

    public String getCollegeIntroduction() 
    {
        return collegeIntroduction;
    }

    public void setLogo(String logo)
    {
        this.logo = logo;
    }

    public String getLogo()
    {
        return logo;
    }


    @Override
    public String toString() {
        return new ToStringBuilder(this, ToStringStyle.MULTI_LINE_STYLE)
            .append("universityId", getUniversityId())
            .append("collegeId", getCollegeId())
            .append("collegeName", getCollegeName())
            .append("collegeEmail", getCollegeEmail())
            .append("collegePhone", getCollegePhone())
            .append("collegeAddress", getCollegeAddress())
            .append("collegeWebsite", getCollegeWebsite())
            .append("collegeLeader", getCollegeLeader())
            .append("studentNumber", getStudentNumber())
            .append("advancedSubject", getAdvancedSubject())
            .append("collegeIntroduction", getCollegeIntroduction())
            .append("logo", getLogo())
            .append("createBy", getCreateBy())
            .append("createTime", getCreateTime())
            .append("updateBy", getUpdateBy())
            .append("updateTime", getUpdateTime())
            .toString();
    }
}
