package com.ruoyi.system.domain;

import com.alibaba.excel.annotation.ExcelProperty;
import com.alibaba.excel.annotation.write.style.ColumnWidth;
import com.alibaba.excel.annotation.write.style.HeadFontStyle;
import com.alibaba.excel.annotation.write.style.HeadRowHeight;
import com.ruoyi.common.annotation.*;
import com.ruoyi.common.core.domain.BaseEntity;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;

import java.util.Date;
import java.util.List;

/**
 * 大学信息对象 sys_university
 *
 * @author subingbo
 * @date 2025-10-24
 */
@ColumnWidth(16) //设置列的宽度
@HeadRowHeight(14) //设置表头行的高度
@HeadFontStyle(fontHeightInPoints = 11)//设置表头行的字体样式
@NoArgsConstructor
@AllArgsConstructor
public class SysUniversity extends BaseEntity {
    private static final long serialVersionUID = 1L;

    /**
     * 学校编号
     */
    @ExcelProperty("学校编号")
    private Long id;

    /**
     * 学校名
     */
    @ExcelProperty("学校名")
    @Excel(name = "学校名")
    private String name;

    /**
     * 省份id
     */
    @ExcelProperty("省份id")
    @Excel(name = "省份id")
    private Long provinceId;

    /**
     * 所属部位，教育部等
     */
    @ExcelProperty("所属部委")
    @Excel(name = "所属部委，教育部等")
    private String department;

    /**
     * 办学层次，本专科，中外合作，内地与港澳台
     */
    @ExcelProperty("办学层次")
    @Excel(name = "办学层次，本专科，中外合作，内地与港澳台")
    private String eucationalLevel;

    /**
     * 院校类型，综合，理工，财经，政法等
     */
    @ExcelProperty("院校类型")
    @Excel(name = "院校类型，综合，理工，财经，政法等")
    private String professionalType;

    /**
     * 办学类型，公办或民办
     */
    @ExcelProperty("办学类型")
    @Excel(name = "办学类型，公办或民办")
    private String universityType;

    /**
     * 学校地址
     */
    @ExcelProperty("学校地址")
    @Excel(name = "学校地址")
    private String address;

    /**
     * 学校邮箱
     */
    @ExcelProperty("学校邮箱")
    @Excel(name = "学校邮箱")
    private String email;

    /**
     * 学校电话
     */
    @ExcelProperty("学校电话")
    @Excel(name = "学校电话")
    private String phone;

    /**
     * 学校官网
     */
    @ExcelProperty("学校官网")
    @Excel(name = "学校官网")
    private String webAddress;

    /**
     * 创建时间
     */
    @ExcelProperty("创建时间")
    @Excel(name = "创建时间")
    private String buildYear;

    /**
     * 学校面积
     */
    @ExcelProperty("学校面积")
    @Excel(name = "学校面积")
    private String area;

    /**
     * 主管部门
     */
    @ExcelProperty("主管部门")
    @Excel(name = "主管部门")
    private String leader;

    /**
     * 校徽图片
     */
    @ExcelProperty("校徽图片")
    @Excel(name = "校徽图片")
    private String logo;

    /** 省份名称（关联 province 表，非持久化展示字段） */
    private String province;

    //@ExcelProperty("标签保研名额")

    //@Excel(name = "标签保研名额，军校等")
    private List<String> label;

    //@ExcelProperty("院校特色985，211，华伍等")
    //@Excel(name = "院校特色985，211，华伍等")
    private List<String> characteristics;

    /**
     * 创建时间
     */
    @CreateTime
    private Date createTime;

    /**
     * 更新时间
     */
    @UpdateTime
    private Date updateTime;

    /**
     * 创建用户
     */
    @CreateBy
    private String createBy;

    /**
     * 更新用户
     */
    @UpdateBy
    private String updateBy;

    @Override
    public Date getUpdateTime() {
        return updateTime;
    }

    @Override
    public void setUpdateTime(Date updateTime) {
        this.updateTime = updateTime;
    }

    @Override
    public String getCreateBy() {
        return createBy;
    }

    @Override
    public void setCreateBy(String createBy) {
        this.createBy = createBy;
    }

    @Override
    public String getUpdateBy() {
        return updateBy;
    }

    @Override
    public void setUpdateBy(String updateBy) {
        this.updateBy = updateBy;
    }

    @Override
    public Date getCreateTime() {
        return createTime;
    }

    @Override
    public void setCreateTime(Date createTime) {
        this.createTime = createTime;
    }

    public List<String> getLabel() {
        return label;
    }

    public void setLabel(List<String> label) {
        this.label = label;
    }

    public List<String> getCharacteristics() {
        return characteristics;
    }

    public void setCharacteristics(List<String> characteristics) {
        this.characteristics = characteristics;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public Long getId() {
        return id;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getName() {
        return name;
    }

    public void setProvinceId(Long provinceId) {
        this.provinceId = provinceId;
    }

    public Long getProvinceId() {
        return provinceId;
    }

    public void setDepartment(String department) {
        this.department = department;
    }

    public String getDepartment() {
        return department;
    }

    public void setEucationalLevel(String eucationalLevel) {
        this.eucationalLevel = eucationalLevel;
    }

    public String getEucationalLevel() {
        return eucationalLevel;
    }

    public void setProfessionalType(String professionalType) {
        this.professionalType = professionalType;
    }

    public String getProfessionalType() {
        return professionalType;
    }

    public void setUniversityType(String universityType) {
        this.universityType = universityType;
    }

    public String getUniversityType() {
        return universityType;
    }

    public void setAddress(String address) {
        this.address = address;
    }

    public String getAddress() {
        return address;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getEmail() {
        return email;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getPhone() {
        return phone;
    }

    public void setWebAddress(String webAddress) {
        this.webAddress = webAddress;
    }

    public String getWebAddress() {
        return webAddress;
    }

    public void setBuildYear(String buildYear) {
        this.buildYear = buildYear;
    }

    public String getBuildYear() {
        return buildYear;
    }

    public void setArea(String area) {
        this.area = area;
    }

    public String getArea() {
        return area;
    }

    public void setLeader(String leader) {
        this.leader = leader;
    }

    public String getLeader() {
        return leader;
    }

    public void setLogo(String logo) {
        this.logo = logo;
    }

    public String getLogo() {
        return logo;
    }

    public void setProvince(String province) {
        this.province = province;
    }

    public String getProvince() {
        return province;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this, ToStringStyle.MULTI_LINE_STYLE)
                .append("id", getId())
                .append("name", getName())
                .append("provinceId", getProvinceId())
                .append("department", getDepartment())
                .append("eucationalLevel", getEucationalLevel())
                .append("professionalType", getProfessionalType())
                .append("universityType", getUniversityType())
                .append("address", getAddress())
                .append("email", getEmail())
                .append("phone", getPhone())
                .append("webAddress", getWebAddress())
                .append("buildYear", getBuildYear())
                .append("area", getArea())
                .append("leader", getLeader())
                .append("logo", getLogo())
                .toString();
    }
}
