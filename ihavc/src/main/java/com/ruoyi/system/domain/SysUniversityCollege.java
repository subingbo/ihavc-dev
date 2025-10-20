package com.ruoyi.system.domain;

import java.util.List;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;

/**
 * 关联院校与学院对象 sys_university_college
 * 
 * @author subingbo
 * @date 2025-10-20
 */
public class SysUniversityCollege extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 学院id */
    private Long collegeId;

    /** 院校id */
    @Excel(name = "院校id")
    private Long universityId;

    /** $table.subTable.functionName信息 */
    private List<SysCollege> sysCollegeList;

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

    public List<SysCollege> getSysCollegeList()
    {
        return sysCollegeList;
    }

    public void setSysCollegeList(List<SysCollege> sysCollegeList)
    {
        this.sysCollegeList = sysCollegeList;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this, ToStringStyle.MULTI_LINE_STYLE)
            .append("collegeId", getCollegeId())
            .append("universityId", getUniversityId())
            .append("sysCollegeList", getSysCollegeList())
            .toString();
    }
}
