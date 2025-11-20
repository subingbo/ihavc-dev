package com.ruoyi.system.domain;

import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;

/**
 * ${subTable.functionName}对象 sys_college
 * 
 * @author subingbo
 * @date 2025-10-20
 */
public class SysCollege extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    public Long getUniversity_id() {
        return university_id;
    }

    public void setUniversity_id(Long university_id) {
        this.university_id = university_id;
    }

    /** 院校id */
    private Long university_id;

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

    @Override
    public String toString() {
        return new ToStringBuilder(this, ToStringStyle.MULTI_LINE_STYLE)
            .append("collegeId", getCollegeId())
            .append("collegeName", getCollegeName())
            .append("collegeEmail", getCollegeEmail())
            .append("collegePhone", getCollegePhone())
            .append("collegeAddress", getCollegeAddress())
            .append("collegeWebsite", getCollegeWebsite())
            .append("createBy", getCreateBy())
            .append("createTime", getCreateTime())
            .append("updateBy", getUpdateBy())
            .append("updateTime", getUpdateTime())
            .toString();
    }
}
