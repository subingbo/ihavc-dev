package com.ruoyi.system.domain;

import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;

/**
 * 开放日老师关联表对象 sys_open_teacher
 * 
 * @author ruoyi
 * @date 2026-02-03
 */
public class SysOpenTeacher extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 开放日id */
    @Excel(name = "开放日id")
    private Long openId;

    /** 老师id */
    @Excel(name = "老师id")
    private Long teacherId;

    public void setOpenId(Long openId) 
    {
        this.openId = openId;
    }

    public Long getOpenId() 
    {
        return openId;
    }

    public void setTeacherId(Long teacherId) 
    {
        this.teacherId = teacherId;
    }

    public Long getTeacherId() 
    {
        return teacherId;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this, ToStringStyle.MULTI_LINE_STYLE)
            .append("openId", getOpenId())
            .append("teacherId", getTeacherId())
            .toString();
    }
}
