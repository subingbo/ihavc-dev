package com.ruoyi.system.domain.vo;

import com.fasterxml.jackson.annotation.JsonFormat;
import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;

import java.util.Date;
import java.util.List;

/**
 * 大学报名中学宣讲会请求VO
 * 
 * @author ruoyi
 */
@ApiModel("大学报名中学宣讲会请求VO")
public class LectureSignUpVo
{
    @ApiModelProperty(value = "大学ID", required = true)
    private Long universityId;

    @ApiModelProperty(value = "宣讲会ID", required = true)
    private Long lectureId;

    // ========== 直播信息 ==========
    @ApiModelProperty(value = "直播标题", required = true)
    private String liveTitle;

    @ApiModelProperty(value = "直播主题")
    private String liveTopic;

    @ApiModelProperty(value = "主讲人")
    private String lecturer;

    @ApiModelProperty(value = "直播时间")
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private Date liveTime;

    @ApiModelProperty(value = "直播链接")
    private String liveUrl;

    @ApiModelProperty(value = "最大观看人数限制")
    private Long maxViewers;

    @ApiModelProperty(value = "直播描述")
    private String description;

    @ApiModelProperty(value = "开始时间")
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private Date startTime;

    @ApiModelProperty(value = "结束时间")
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private Date endTime;

    // ========== 负责老师信息（支持多个老师） ==========
    @ApiModelProperty(value = "老师信息列表", required = true)
    private List<TeacherInfo> teachers;

    /**
     * 老师信息内嵌类
     */
    @ApiModel("老师信息")
    public static class TeacherInfo {
        @ApiModelProperty(value = "老师ID（已有老师时传入，新建老师时不传）")
        private Long teacherId;

        @ApiModelProperty(value = "老师名称（新建老师时必传）")
        private String teacherName;

        @ApiModelProperty(value = "老师职位（新建老师时必传）")
        private String teacherPosition;

        @ApiModelProperty(value = "老师领域（新建老师时可选）")
        private String teacherField;

        @ApiModelProperty(value = "学院ID（新建老师时可选）")
        private Long collegeId;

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

    public Long getUniversityId() {
        return universityId;
    }

    public void setUniversityId(Long universityId) {
        this.universityId = universityId;
    }

    public Long getLectureId() {
        return lectureId;
    }

    public void setLectureId(Long lectureId) {
        this.lectureId = lectureId;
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

    public Date getLiveTime() {
        return liveTime;
    }

    public void setLiveTime(Date liveTime) {
        this.liveTime = liveTime;
    }

    public String getLiveUrl() {
        return liveUrl;
    }

    public void setLiveUrl(String liveUrl) {
        this.liveUrl = liveUrl;
    }

    public Long getMaxViewers() {
        return maxViewers;
    }

    public void setMaxViewers(Long maxViewers) {
        this.maxViewers = maxViewers;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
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

    public List<TeacherInfo> getTeachers() {
        return teachers;
    }

    public void setTeachers(List<TeacherInfo> teachers) {
        this.teachers = teachers;
    }
}
