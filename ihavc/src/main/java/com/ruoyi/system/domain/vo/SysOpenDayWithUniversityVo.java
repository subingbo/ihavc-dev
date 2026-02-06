package com.ruoyi.system.domain.vo;

import com.ruoyi.system.domain.SysCollege;
import com.ruoyi.system.domain.SysUniversity;
import com.ruoyi.system.domain.vo.SysOpenDayWithCollegesVo;

import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
import java.util.List;

/**
 * 开放日及学院和大学信息VO
 * 
 * @author ruoyi
 * @date 2026-02-06
 */
@ApiModel(description = "开放日及学院和大学信息")
public class SysOpenDayWithUniversityVo {
    
    private static final long serialVersionUID = 1L;

    /** 开放日基本信息 */
    @ApiModelProperty(value = "开放日基本信息")
    private SysOpenDayWithCollegesVo openDayInfo;

    /** 对应的大学信息 */
    @ApiModelProperty(value = "对应的大学信息")
    private SysUniversity universityInfo;

    /** 参与的学院列表 */
    @ApiModelProperty(value = "参与的学院列表")
    private List<SysCollege> colleges;

    /** 学院总数 */
    @ApiModelProperty(value = "参与学院总数")
    private Integer collegeCount;

    public SysOpenDayWithUniversityVo() {
    }

    public SysOpenDayWithUniversityVo(SysOpenDayWithCollegesVo openDayInfo, SysUniversity universityInfo) {
        this.openDayInfo = openDayInfo;
        this.universityInfo = universityInfo;
        if (openDayInfo != null) {
            this.colleges = openDayInfo.getColleges();
            this.collegeCount = openDayInfo.getCollegeCount();
        }
    }

    public SysOpenDayWithCollegesVo getOpenDayInfo() {
        return openDayInfo;
    }

    public void setOpenDayInfo(SysOpenDayWithCollegesVo openDayInfo) {
        this.openDayInfo = openDayInfo;
        if (openDayInfo != null) {
            this.colleges = openDayInfo.getColleges();
            this.collegeCount = openDayInfo.getCollegeCount();
        }
    }

    public SysUniversity getUniversityInfo() {
        return universityInfo;
    }

    public void setUniversityInfo(SysUniversity universityInfo) {
        this.universityInfo = universityInfo;
    }

    public List<SysCollege> getColleges() {
        return colleges;
    }

    public void setColleges(List<SysCollege> colleges) {
        this.colleges = colleges;
        this.collegeCount = colleges != null ? colleges.size() : 0;
        if (this.openDayInfo != null) {
            this.openDayInfo.setColleges(colleges);
        }
    }

    public Integer getCollegeCount() {
        return collegeCount;
    }

    public void setCollegeCount(Integer collegeCount) {
        this.collegeCount = collegeCount;
        if (this.openDayInfo != null) {
            this.openDayInfo.setCollegeCount(collegeCount);
        }
    }

    @Override
    public String toString() {
        return "SysOpenDayWithUniversityVo{" +
                "openDayInfo=" + openDayInfo +
                ", universityInfo=" + universityInfo +
                ", colleges=" + colleges +
                ", collegeCount=" + collegeCount +
                '}';
    }
}