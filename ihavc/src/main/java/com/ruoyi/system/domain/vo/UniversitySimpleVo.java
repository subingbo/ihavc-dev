package com.ruoyi.system.domain.vo;

import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;

/**
 * 高校简要信息VO
 * 
 * @author ruoyi
 */
@ApiModel("高校简要信息")
public class UniversitySimpleVo
{
    @ApiModelProperty("高校ID")
    private Long id;

    @ApiModelProperty("高校名称")
    private String name;

    public Long getId()
    {
        return id;
    }

    public void setId(Long id)
    {
        this.id = id;
    }

    public String getName()
    {
        return name;
    }

    public void setName(String name)
    {
        this.name = name;
    }

    @Override
    public String toString()
    {
        return "UniversitySimpleVo{" +
                "id=" + id +
                ", name='" + name + '\'' +
                '}';
    }
}
