package com.ruoyi.system.domain.vo;

import com.fasterxml.jackson.annotation.JsonFormat;
import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;

import java.util.Date;
import java.util.List;

/**
 * 直播间审核详情VO
 * 用于中学审核高校报名时查看直播间详细信息
 * 
 * @author ruoyi
 */
@ApiModel("直播间审核详情VO")
public class LiveReviewVo
{
    @ApiModelProperty("直播间ID")
    private Long id;

    @ApiModelProperty("宣讲会ID")
    private Long lectureId;

    @ApiModelProperty("宣讲会主题")
    private String lectureTheme;

    @ApiModelProperty("报名截止时间")
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private Date registrationDeadline;

    @ApiModelProperty("高校ID")
    private Long universityId;

    @ApiModelProperty("高校名称")
    private String universityName;

    @ApiModelProperty("直播标题")
    private String liveTitle;

    @ApiModelProperty("直播主题")
    private String liveTopic;

    @ApiModelProperty("主讲人")
    private String lecturer;

    @ApiModelProperty("直播描述")
    private String description;

    @ApiModelProperty("直播时间")
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private Date liveTime;

    @ApiModelProperty("开始时间")
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private Date startTime;

    @ApiModelProperty("结束时间")
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private Date endTime;

    @ApiModelProperty("审核状态(0未报名 1审核中 2已同意 3已拒绝 4已取消)")
    private String auditStatus;

    @ApiModelProperty("直播状态")
    private String status;

    @ApiModelProperty("最大观看人数限制")
    private Long maxViewers;

    @ApiModelProperty("负责老师列表")
    private List<TeacherInfo> teachers;

    @ApiModelProperty("创建时间")
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private Date createTime;

    /**
     * 老师信息内嵌类
     */
    @ApiModel("老师信息")
    public static class TeacherInfo {
        @ApiModelProperty("老师ID")
        private Long teacherId;

        @ApiModelProperty("老师名称")
        private String teacherName;

        @ApiModelProperty("老师职位")
        private String teacherPosition;

        @ApiModelProperty("老师领域")
        private String teacherField;

        @ApiModelProperty("学院ID")
        private Long collegeId;

        // Getter and Setter
        public Long getTeacherId() {
            return teacherId;
        }

        public void setTeacherId(Long teacherId) {
            this.teacherId = teacherId;
        }

        public String getTeacherName() {
            return teacherName;
        }

        public void setTeacherName(String teacherName) {
            this.teacherName = teacherName;
        }

        public String getTeacherPosition() {
            return teacherPosition;
        }

        public void setTeacherPosition(String teacherPosition) {
            this.teacherPosition = teacherPosition;
        }

        public String getTeacherField() {
            return teacherField;
        }

        public void setTeacherField(String teacherField) {
            this.teacherField = teacherField;
        }

        public Long getCollegeId() {
            return collegeId;
        }

        public void setCollegeId(Long collegeId) {
            this.collegeId = collegeId;
        }
    }

    // Getter and Setter
    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public Long getLectureId() {
        return lectureId;
    }

    public void setLectureId(Long lectureId) {
        this.lectureId = lectureId;
    }

    public String getLectureTheme() {
        return lectureTheme;
    }

    public void setLectureTheme(String lectureTheme) {
        this.lectureTheme = lectureTheme;
    }

    public Date getRegistrationDeadline()
    {
        return registrationDeadline;
    }

    public void setRegistrationDeadline(Date registrationDeadline)
    {
        this.registrationDeadline = registrationDeadline;
    }

    public Long getUniversityId() {
        return universityId;
    }

    public void setUniversityId(Long universityId) {
        this.universityId = universityId;
    }

    public String getUniversityName() {
        return universityName;
    }

    public void setUniversityName(String universityName) {
        this.universityName = universityName;
    }

    public String getLiveTitle() {
        return liveTitle;
    }

    public void setLiveTitle(String liveTitle) {
        this.liveTitle = liveTitle;
    }

    public String getLiveTopic() {
        return liveTopic;
    }

    public void setLiveTopic(String liveTopic) {
        this.liveTopic = liveTopic;
    }

    public String getLecturer() {
        return lecturer;
    }

    public void setLecturer(String lecturer) {
        this.lecturer = lecturer;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public Date getLiveTime() {
        return liveTime;
    }

    public void setLiveTime(Date liveTime) {
        this.liveTime = liveTime;
    }

    public Date getStartTime() {
        return startTime;
    }

    public void setStartTime(Date startTime) {
        this.startTime = startTime;
    }

    public Date getEndTime() {
        return endTime;
    }

    public void setEndTime(Date endTime) {
        this.endTime = endTime;
    }

    public String getAuditStatus() {
        return auditStatus;
    }

    public void setAuditStatus(String auditStatus) {
        this.auditStatus = auditStatus;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public Long getMaxViewers() {
        return maxViewers;
    }

    public void setMaxViewers(Long maxViewers) {
        this.maxViewers = maxViewers;
    }

    public List<TeacherInfo> getTeachers() {
        return teachers;
    }

    public void setTeachers(List<TeacherInfo> teachers) {
        this.teachers = teachers;
    }

    public Date getCreateTime() {
        return createTime;
    }

    public void setCreateTime(Date createTime) {
        this.createTime = createTime;
    }
}
