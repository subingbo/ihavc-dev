package com.ruoyi.system.domain.vo;

import com.ruoyi.system.domain.SysCollege;
import com.ruoyi.system.domain.SysOpenDay;
import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
import java.util.List;

/**
 * 开放日及学院信息VO
 * 
 * @author ruoyi
 * @date 2026-02-05
 */
@ApiModel(description = "开放日及学院信息")
public class SysOpenDayWithCollegesVo extends SysOpenDay {
    
    private static final long serialVersionUID = 1L;

    /** 参与的学院列表 */
    @ApiModelProperty(value = "参与的学院列表")
    private List<SysCollege> colleges;

    /** 学院总数 */
    @ApiModelProperty(value = "参与学院总数")
    private Integer collegeCount;

    public List<SysCollege> getColleges() {
        return colleges;
    }

    public void setColleges(List<SysCollege> colleges) {
        this.colleges = colleges;
        this.collegeCount = colleges != null ? colleges.size() : 0;
    }

    public Integer getCollegeCount() {
        return collegeCount;
    }

    public void setCollegeCount(Integer collegeCount) {
        this.collegeCount = collegeCount;
    }

    @Override
    public String toString() {
        return "SysOpenDayWithCollegesVo{" +
                "colleges=" + colleges +
                ", collegeCount=" + collegeCount +
                "} " + super.toString();
    }
}