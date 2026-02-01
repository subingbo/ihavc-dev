package com.ruoyi.system.domain.vo;

import com.fasterxml.jackson.annotation.JsonFormat;
import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;

import java.util.Date;
import java.util.List;

/**
 * 咨询会及参与高校信息VO
 * 
 * @author ruoyi
 */
@ApiModel("咨询会及参与高校信息")
public class LectureWithUniversitiesVo
{
    @ApiModelProperty("咨询会ID")
    private Long id;

    @ApiModelProperty("中学名称")
    private String schoolName;

    @ApiModelProperty("中学logo")
    private String schoolLogo;

    @ApiModelProperty("咨询会主题")
    private String lectureTheme;

    @ApiModelProperty("开始时间")
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private Date startTime;

    @ApiModelProperty("结束时间")
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private Date endTime;

    @ApiModelProperty("报名截止时间")
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private Date registrationDeadline;

    @ApiModelProperty("咨询会状态")
    private String status;

    @ApiModelProperty("中学所在城市")
    private String city;

    @ApiModelProperty("中学类型")
    private String schoolType;

    @ApiModelProperty("办学性质")
    private String nature;

    @ApiModelProperty("学校等级")
    private String level;

    @ApiModelProperty("参加的高校列表")
    private List<UniversitySimpleVo> universities;

    public Long getId()
    {
        return id;
    }

    public void setId(Long id)
    {
        this.id = id;
    }

    public String getSchoolName()
    {
        return schoolName;
    }

    public void setSchoolName(String schoolName)
    {
        this.schoolName = schoolName;
    }

    public String getSchoolLogo()
    {
        return schoolLogo;
    }

    public void setSchoolLogo(String schoolLogo)
    {
        this.schoolLogo = schoolLogo;
    }

    public String getLectureTheme()
    {
        return lectureTheme;
    }

    public void setLectureTheme(String lectureTheme)
    {
        this.lectureTheme = lectureTheme;
    }

    public Date getStartTime()
    {
        return startTime;
    }

    public void setStartTime(Date startTime)
    {
        this.startTime = startTime;
    }

    public Date getEndTime()
    {
        return endTime;
    }

    public void setEndTime(Date endTime)
    {
        this.endTime = endTime;
    }

    public Date getRegistrationDeadline()
    {
        return registrationDeadline;
    }

    public void setRegistrationDeadline(Date registrationDeadline)
    {
        this.registrationDeadline = registrationDeadline;
    }

    public String getStatus()
    {
        return status;
    }

    public void setStatus(String status)
    {
        this.status = status;
    }

    public String getCity()
    {
        return city;
    }

    public void setCity(String city)
    {
        this.city = city;
    }

    public String getSchoolType()
    {
        return schoolType;
    }

    public void setSchoolType(String schoolType)
    {
        this.schoolType = schoolType;
    }

    public String getNature()
    {
        return nature;
    }

    public void setNature(String nature)
    {
        this.nature = nature;
    }

    public String getLevel()
    {
        return level;
    }

    public void setLevel(String level)
    {
        this.level = level;
    }

    public List<UniversitySimpleVo> getUniversities()
    {
        return universities;
    }

    public void setUniversities(List<UniversitySimpleVo> universities)
    {
        this.universities = universities;
    }

    @Override
    public String toString()
    {
        return "LectureWithUniversitiesVo{" +
                "id=" + id +
                ", schoolName='" + schoolName + '\'' +
                ", schoolLogo='" + schoolLogo + '\'' +
                ", lectureTheme='" + lectureTheme + '\'' +
                ", startTime=" + startTime +
                ", endTime=" + endTime +
                ", status='" + status + '\'' +
                ", city='" + city + '\'' +
                ", schoolType='" + schoolType + '\'' +
                ", nature='" + nature + '\'' +
                ", level='" + level + '\'' +
                ", universities=" + universities +
                '}';
    }
}
