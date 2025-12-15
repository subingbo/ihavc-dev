package com.ruoyi.system.domain;

import java.util.List;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;

/**
 * 院校开放日和学院关联表对象 sys_open_college
 * 
 * @author ruoyi
 * @date 2025-12-02
 */
public class SysOpenCollege extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 开放日id */
    private Long openDayId;

    /** 学院id */
    private Long collegeId;

    /** 学院信息信息 */
    private List<SysCollege> sysCollegeList;

    public void setOpenDayId(Long openDayId) 
    {
        this.openDayId = openDayId;
    }

    public Long getOpenDayId() 
    {
        return openDayId;
    }

    public void setCollegeId(Long collegeId) 
    {
        this.collegeId = collegeId;
    }

    public Long getCollegeId() 
    {
        return collegeId;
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
            .append("openDayId", getOpenDayId())
            .append("collegeId", getCollegeId())
            .append("sysCollegeList", getSysCollegeList())
            .toString();
    }
}
