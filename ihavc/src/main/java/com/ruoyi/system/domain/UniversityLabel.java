package com.ruoyi.system.domain;

import java.util.List;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;

/**
 * 关联院校和标签对象 university_label
 * 
 * @author subingbo
 * @date 2025-10-20
 */
public class UniversityLabel extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** $column.columnComment */
    private Long id;

    /** 学校id */
    @Excel(name = "学校id")
    private Long universityId;

    /** 标签id */
    @Excel(name = "标签id")
    private Long labelId;

    /** $table.subTable.functionName信息 */
    private List<LabelInfo> labelInfoList;

    public void setId(Long id) 
    {
        this.id = id;
    }

    public Long getId() 
    {
        return id;
    }

    public void setUniversityId(Long universityId) 
    {
        this.universityId = universityId;
    }

    public Long getUniversityId() 
    {
        return universityId;
    }

    public void setLabelId(Long labelId) 
    {
        this.labelId = labelId;
    }

    public Long getLabelId() 
    {
        return labelId;
    }

    public List<LabelInfo> getLabelInfoList()
    {
        return labelInfoList;
    }

    public void setLabelInfoList(List<LabelInfo> labelInfoList)
    {
        this.labelInfoList = labelInfoList;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this, ToStringStyle.MULTI_LINE_STYLE)
            .append("id", getId())
            .append("universityId", getUniversityId())
            .append("labelId", getLabelId())
            .append("labelInfoList", getLabelInfoList())
            .toString();
    }
}
