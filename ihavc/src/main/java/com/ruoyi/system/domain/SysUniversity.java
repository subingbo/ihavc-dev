package com.ruoyi.system.domain;

import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;

/**
 * 院校信息对象 sys_university
 * 
 * @author htwng
 * @date 2025-10-01
 */
public class SysUniversity extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 院校ID */
    private Long universityId;

    /** 院校名称 */
    @Excel(name = "院校名称")
    private String universityName;

    /** 院校代码 */
    @Excel(name = "院校代码")
    private String universityCode;

    /** 院校类型 */
    @Excel(name = "院校类型")
    private String universityType;

    /** 院校界面图片URL */
    @Excel(name = "院校界面图片URL")
    private String homepageUrl;

    /** 所在省份 */
    @Excel(name = "所在省份")
    private String locationProvince;

    /** 所在城市 */
    @Excel(name = "所在城市")
    private String locationCity;

    /** 详细地址 */
    @Excel(name = "详细地址")
    private String address;

    /** 邮政编码 */
    @Excel(name = "邮政编码")
    private String postalCode;

    /** 联系电话 */
    @Excel(name = "联系电话")
    private String phone;

    /** 官方网站 */
    @Excel(name = "官方网站")
    private String website;

    /** 是否985院校 */
    @Excel(name = "是否985院校")
    private Integer is985;

    /** 是否211院校 */
    @Excel(name = "是否211院校")
    private Integer is211;

    /** 是否双一流 */
    @Excel(name = "是否双一流")
    private Integer isDoubleFirstClass;

    /** 是否省重点 */
    @Excel(name = "是否省重点")
    private Integer isProvincialKey;

    /** 院校简介 */
    @Excel(name = "院校简介")
    private String description;

    /** $column.columnComment */
    @Excel(name = "${comment}", readConverterExp = "$column.readConverterExp()")
    private Long columnName;

    /** $column.columnComment */
    @Excel(name = "${comment}", readConverterExp = "$column.readConverterExp()")
    private Long columnName2;

    public void setUniversityId(Long universityId) 
    {
        this.universityId = universityId;
    }

    public Long getUniversityId() 
    {
        return universityId;
    }

    public void setUniversityName(String universityName) 
    {
        this.universityName = universityName;
    }

    public String getUniversityName() 
    {
        return universityName;
    }

    public void setUniversityCode(String universityCode) 
    {
        this.universityCode = universityCode;
    }

    public String getUniversityCode() 
    {
        return universityCode;
    }

    public void setUniversityType(String universityType) 
    {
        this.universityType = universityType;
    }

    public String getUniversityType() 
    {
        return universityType;
    }

    public void setHomepageUrl(String homepageUrl) 
    {
        this.homepageUrl = homepageUrl;
    }

    public String getHomepageUrl() 
    {
        return homepageUrl;
    }

    public void setLocationProvince(String locationProvince) 
    {
        this.locationProvince = locationProvince;
    }

    public String getLocationProvince() 
    {
        return locationProvince;
    }

    public void setLocationCity(String locationCity) 
    {
        this.locationCity = locationCity;
    }

    public String getLocationCity() 
    {
        return locationCity;
    }

    public void setAddress(String address) 
    {
        this.address = address;
    }

    public String getAddress() 
    {
        return address;
    }

    public void setPostalCode(String postalCode) 
    {
        this.postalCode = postalCode;
    }

    public String getPostalCode() 
    {
        return postalCode;
    }

    public void setPhone(String phone) 
    {
        this.phone = phone;
    }

    public String getPhone() 
    {
        return phone;
    }

    public void setWebsite(String website) 
    {
        this.website = website;
    }

    public String getWebsite() 
    {
        return website;
    }

    public void setIs985(Integer is985) 
    {
        this.is985 = is985;
    }

    public Integer getIs985() 
    {
        return is985;
    }

    public void setIs211(Integer is211) 
    {
        this.is211 = is211;
    }

    public Integer getIs211() 
    {
        return is211;
    }

    public void setIsDoubleFirstClass(Integer isDoubleFirstClass) 
    {
        this.isDoubleFirstClass = isDoubleFirstClass;
    }

    public Integer getIsDoubleFirstClass() 
    {
        return isDoubleFirstClass;
    }

    public void setIsProvincialKey(Integer isProvincialKey) 
    {
        this.isProvincialKey = isProvincialKey;
    }

    public Integer getIsProvincialKey() 
    {
        return isProvincialKey;
    }

    public void setDescription(String description) 
    {
        this.description = description;
    }

    public String getDescription() 
    {
        return description;
    }

    public void setColumnName(Long columnName) 
    {
        this.columnName = columnName;
    }

    public Long getColumnName() 
    {
        return columnName;
    }

    public void setColumnName2(Long columnName2) 
    {
        this.columnName2 = columnName2;
    }

    public Long getColumnName2() 
    {
        return columnName2;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this, ToStringStyle.MULTI_LINE_STYLE)
            .append("universityId", getUniversityId())
            .append("universityName", getUniversityName())
            .append("universityCode", getUniversityCode())
            .append("universityType", getUniversityType())
            .append("homepageUrl", getHomepageUrl())
            .append("locationProvince", getLocationProvince())
            .append("locationCity", getLocationCity())
            .append("address", getAddress())
            .append("postalCode", getPostalCode())
            .append("phone", getPhone())
            .append("website", getWebsite())
            .append("is985", getIs985())
            .append("is211", getIs211())
            .append("isDoubleFirstClass", getIsDoubleFirstClass())
            .append("isProvincialKey", getIsProvincialKey())
            .append("description", getDescription())
            .append("remark", getRemark())
            .append("columnName", getColumnName())
            .append("columnName2", getColumnName2())
            .toString();
    }
}
