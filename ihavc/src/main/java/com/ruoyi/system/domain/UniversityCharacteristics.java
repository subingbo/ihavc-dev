package com.ruoyi.system.domain;

import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;

/**
 * 特色和院校关联对象 university_characteristics
 * 
 * @author subingbo
 * @date 2025-11-05
 */
public class UniversityCharacteristics extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 院校特色，985，211，双一流，c9等的id */
    @Excel(name = "院校特色，985，211，双一流，c9等的id")
    private Long characteristicsId;

    /** 学校id */
    @Excel(name = "学校id")
    private Long universityId;

    public void setCharacteristicsId(Long characteristicsId) 
    {
        this.characteristicsId = characteristicsId;
    }

    public Long getCharacteristicsId() 
    {
        return characteristicsId;
    }

    public void setUniversityId(Long universityId) 
    {
        this.universityId = universityId;
    }

    public Long getUniversityId() 
    {
        return universityId;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this, ToStringStyle.MULTI_LINE_STYLE)
            .append("characteristicsId", getCharacteristicsId())
            .append("universityId", getUniversityId())
            .toString();
    }
}
