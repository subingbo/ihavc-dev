package com.ruoyi.system.domain;

import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;

/**
 * 特色信息对象 characteristics
 * 
 * @author ruoyi
 * @date 2025-11-05
 */
public class Characteristics extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 院校特色，985，211等 */
    @Excel(name = "院校特色，985，211等")
    private String name;

    /** 特色id */
    private Long id;

    public void setName(String name) 
    {
        this.name = name;
    }

    public String getName() 
    {
        return name;
    }

    public void setId(Long id) 
    {
        this.id = id;
    }

    public Long getId() 
    {
        return id;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this, ToStringStyle.MULTI_LINE_STYLE)
            .append("name", getName())
            .append("id", getId())
            .toString();
    }
}
