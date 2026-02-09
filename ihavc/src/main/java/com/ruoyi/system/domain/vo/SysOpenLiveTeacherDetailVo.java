package com.ruoyi.system.domain.vo;

import com.ruoyi.system.domain.SysOpenliveTeacher;
import com.ruoyi.system.domain.SysUniversityTeacher;
import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;

/**
 * 开放日直播间老师关联详情VO
 * 
 * @author ruoyi
 * @date 2026-02-08
 */
@ApiModel(description = "开放日直播间老师关联详情")
public class SysOpenLiveTeacherDetailVo {
    
    private static final long serialVersionUID = 1L;

    /** 直播间老师关联信息 */
    @ApiModelProperty(value = "直播间老师关联信息")
    private SysOpenliveTeacher openLiveTeacher;

    /** 老师详细信息 */
    @ApiModelProperty(value = "老师详细信息")
    private SysUniversityTeacher teacherDetail;

    public SysOpenLiveTeacherDetailVo() {
    }

    public SysOpenLiveTeacherDetailVo(SysOpenliveTeacher openLiveTeacher, SysUniversityTeacher teacherDetail) {
        this.openLiveTeacher = openLiveTeacher;
        this.teacherDetail = teacherDetail;
    }

    public SysOpenliveTeacher getOpenLiveTeacher() {
        return openLiveTeacher;
    }

    public void setOpenLiveTeacher(SysOpenliveTeacher openLiveTeacher) {
        this.openLiveTeacher = openLiveTeacher;
    }

    public SysUniversityTeacher getTeacherDetail() {
        return teacherDetail;
    }

    public void setTeacherDetail(SysUniversityTeacher teacherDetail) {
        this.teacherDetail = teacherDetail;
    }

    @Override
    public String toString() {
        return "SysOpenLiveTeacherDetailVo{" +
                "openLiveTeacher=" + openLiveTeacher +
                ", teacherDetail=" + teacherDetail +
                '}';
    }
}