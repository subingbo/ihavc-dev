package com.ruoyi.system.domain;

import java.util.Date;
import java.util.List;
import com.fasterxml.jackson.annotation.JsonFormat;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;

/**
 * 中学信息对象 sys_middle_school
 * 
 * @author ruoyi
 * @date 2025-12-21
 */
public class SysMiddleSchool extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 中学id */
    private Long id;

    /** 中学名称 */
    @Excel(name = "中学名称")
    private String name;

    /** 毕业生情况 */
    @Excel(name = "毕业生情况")
    private String graduateSituation;

    /** 联系人 */
    @Excel(name = "联系人")
    private String contacts;

    /** 学校简介 */
    @Excel(name = "学校简介")
    private String introduce;

    /** 中学地址 */
    @Excel(name = "中学地址")
    private String address;

    /** 中学电话 */
    @Excel(name = "中学电话")
    private String phone;

    /** 中学邮箱 */
    @Excel(name = "中学邮箱")
    private String email;

    /** 中学校徽 */
    @Excel(name = "中学校徽")
    private String logo;

    /** 学校等级(国家示范级，省一级等) */
    @Excel(name = "学校等级(国家示范级，省一级等)")
    private String level;

    /** 中学创建时间 */
    @Excel(name = "中学创建时间")
    private Long buildYear;

    /** 广东省内地级市 */
    @Excel(name = "广东省内地级市")
    private String city;

    /** 咨询开始时间 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "咨询开始时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date startTime;

    /** 咨询结束时间 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "咨询结束时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date endTime;

    /** 中学特色标签列表  示范性高中，重点高中，实验学校等*/
    private List<Integer> labels;

    /** 中学类型 */
    @Excel(name = "中学类型（普通高中，完全中学，九年一贯制等）")
    private String schoolType;

    /** 办学性质 */
    @Excel(name = "办学性质（公办，民办，中外合办）")
    private String nature;

    public void setId(Long id) 
    {
        this.id = id;
    }

    public Long getId() 
    {
        return id;
    }

    public void setName(String name) 
    {
        this.name = name;
    }

    public String getName() 
    {
        return name;
    }

    public void setGraduateSituation(String graduateSituation) 
    {
        this.graduateSituation = graduateSituation;
    }

    public String getGraduateSituation() 
    {
        return graduateSituation;
    }

    public void setContacts(String contacts) 
    {
        this.contacts = contacts;
    }

    public String getContacts() 
    {
        return contacts;
    }

    public void setIntroduce(String introduce) 
    {
        this.introduce = introduce;
    }

    public String getIntroduce() 
    {
        return introduce;
    }

    public void setAddress(String address) 
    {
        this.address = address;
    }

    public String getAddress() 
    {
        return address;
    }

    public void setPhone(String phone) 
    {
        this.phone = phone;
    }

    public String getPhone() 
    {
        return phone;
    }

    public void setEmail(String email) 
    {
        this.email = email;
    }

    public String getEmail() 
    {
        return email;
    }

    public void setLogo(String logo) 
    {
        this.logo = logo;
    }

    public String getLogo() 
    {
        return logo;
    }

    public void setLevel(String level) 
    {
        this.level = level;
    }

    public String getLevel() 
    {
        return level;
    }

    public void setBuildYear(Long buildYear) 
    {
        this.buildYear = buildYear;
    }

    public Long getBuildYear() 
    {
        return buildYear;
    }

    public void setCity(String city) 
    {
        this.city = city;
    }

    public String getCity() 
    {
        return city;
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

    public void setLabels(List<Integer> labels) 
    {
        this.labels = labels;
    }

    public List<Integer> getLabels() 
    {
        return labels;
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

    @Override
    public String toString() {
        return new ToStringBuilder(this, ToStringStyle.MULTI_LINE_STYLE)
            .append("id", getId())
            .append("name", getName())
            .append("graduateSituation", getGraduateSituation())
            .append("contacts", getContacts())
            .append("introduce", getIntroduce())
            .append("address", getAddress())
            .append("phone", getPhone())
            .append("email", getEmail())
            .append("logo", getLogo())
            .append("level", getLevel())
            .append("buildYear", getBuildYear())
            .append("city", getCity())
            .append("startTime", getStartTime())
            .append("endTime", getEndTime())
            .append("createTime", getCreateTime())
            .append("updateTime", getUpdateTime())
            .append("createBy", getCreateBy())
            .append("updateBy", getUpdateBy())
            .toString();
    }
}
