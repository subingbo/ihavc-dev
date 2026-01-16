package com.ruoyi.system.domain.vo;

import com.fasterxml.jackson.annotation.JsonFormat;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;
import com.ruoyi.system.domain.SysUniversityTeacher;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;

import java.util.Date;
import java.util.List;

/**
 * 宣讲会直播间VO对象
 *
 * @author ruoyi
 * @date 2025-12-17
 */
public class SysLectureLiveVo extends BaseEntity {
    private static final long serialVersionUID = 1L;


    /** 直播id */
    private Long id;

    /** 所属中学id */
    @Excel(name = "所属中学id")
    private Long middleSchoolId;

    /** 宣讲会id */
    @Excel(name = "宣讲会id")
    private Long lectureId;

    /** 审核状态(0未报名 1审核中 2已同意 3已拒绝 4已取消) */
    @Excel(name = "审核状态")
    private String auditStatus;

    /** 直播院校id */
    @Excel(name = "直播院校id")
    private Long universityId;

    /** 直播院校名称 */
    @Excel(name = "直播院校名称")
    private String universityName;

    /** 直播标题 */
    @Excel(name = "直播标题")
    private String liveTitle;

    /** 直播主题 */
    @Excel(name = "直播主题")
    private String liveTopic;

    /** 主讲人（如清华大学招生办等） */
    @Excel(name = "主讲人", readConverterExp = "如=清华大学招生办等")
    private String lecturer;

    /** 直播时间 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "直播时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date liveTime;

    /** 直播状态 */
    @Excel(name = "直播状态")
    private String status;

    /** 排队人数 */
    @Excel(name = "排队人数")
    private Long lineLength;

    /** 直播链接 */
    @Excel(name = "直播链接")
    private String liveUrl;

    /** 观看人数 */
    @Excel(name = "观看人数")
    private Long viewerCount;

    /** 最大观看人数限制 */
    @Excel(name = "最大观看人数限制")
    private Long maxViewers;

    /** 直播描述 */
    @Excel(name = "直播描述")
    private String description;

    /** 开始时间 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "开始时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date startTime;

    /** 结束时间 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "结束时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date endTime;

    /** 老师id */
    private Long teacherId;

    /** 学院id */
    @Excel(name = "学院id")
    private Long collegeId;

    /** 老师名称 */
    @Excel(name = "老师名称")
    private String teacherName;

    /** 老师职位 */
    @Excel(name = "老师职位")
    private String teacherPosition;

    /** 老师的领域 */
    @Excel(name = "老师的领域")
    private String teacherField;

    /** 老师状态（已离线，在线，忙碌） */
    @Excel(name = "老师状态", readConverterExp = "已=离线，在线，忙碌")
    private String teacherStatus;

    /** 中学名称 */
    @Excel(name = "中学名称")
    private String middleSchoolName;

    /** 中学地址 */
    @Excel(name = "中学地址")
    private String middleSchoolAddress;

    /** 中学电话 */
    @Excel(name = "中学电话")
    private String middleSchoolPhone;

    /** 中学邮箱 */
    @Excel(name = "中学邮箱")
    private String middleSchoolEmail;

    /** 中学校徽 */
    @Excel(name = "中学校徽")
    private String middleSchoolLogo;

    /** 中学创建年份 */
    @Excel(name = "中学创建年份")
    private Integer middleSchoolBuildYear;

    /** 中学所在城市 */
    @Excel(name = "中学所在城市")
    private String middleSchoolCity;

    /** 中学在线咨询主题 */
    @Excel(name = "中学在线咨询主题")
    private String lectureTheme;

    /** 老师列表 */
    private List<SysUniversityTeacher> teacherList;

    // ========== Getter and Setter 方法 ==========

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public Long getMiddleSchoolId() {
        return middleSchoolId;
    }

    public void setMiddleSchoolId(Long middleSchoolId) {
        this.middleSchoolId = middleSchoolId;
    }

    public Long getLectureId() {
        return lectureId;
    }

    public void setLectureId(Long lectureId) {
        this.lectureId = lectureId;
    }

    public String getAuditStatus() {
        return auditStatus;
    }

    public void setAuditStatus(String auditStatus) {
        this.auditStatus = auditStatus;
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

    public Date getLiveTime() {
        return liveTime;
    }

    public void setLiveTime(Date liveTime) {
        this.liveTime = liveTime;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public Long getLineLength() {
        return lineLength;
    }

    public void setLineLength(Long lineLength) {
        this.lineLength = lineLength;
    }

    public String getLiveUrl() {
        return liveUrl;
    }

    public void setLiveUrl(String liveUrl) {
        this.liveUrl = liveUrl;
    }

    public Long getViewerCount() {
        return viewerCount;
    }

    public void setViewerCount(Long viewerCount) {
        this.viewerCount = viewerCount;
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

    public Long getTeacherId() {
        return teacherId;
    }

    public void setTeacherId(Long teacherId) {
        this.teacherId = teacherId;
    }

    public Long getCollegeId() {
        return collegeId;
    }

    public void setCollegeId(Long collegeId) {
        this.collegeId = collegeId;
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

    public String getTeacherStatus() {
        return teacherStatus;
    }

    public void setTeacherStatus(String teacherStatus) {
        this.teacherStatus = teacherStatus;
    }

    public String getMiddleSchoolName() {
        return middleSchoolName;
    }

    public void setMiddleSchoolName(String middleSchoolName) {
        this.middleSchoolName = middleSchoolName;
    }

    public String getMiddleSchoolAddress() {
        return middleSchoolAddress;
    }

    public void setMiddleSchoolAddress(String middleSchoolAddress) {
        this.middleSchoolAddress = middleSchoolAddress;
    }

    public String getMiddleSchoolPhone() {
        return middleSchoolPhone;
    }

    public void setMiddleSchoolPhone(String middleSchoolPhone) {
        this.middleSchoolPhone = middleSchoolPhone;
    }

    public String getMiddleSchoolEmail() {
        return middleSchoolEmail;
    }

    public void setMiddleSchoolEmail(String middleSchoolEmail) {
        this.middleSchoolEmail = middleSchoolEmail;
    }

    public String getMiddleSchoolLogo() {
        return middleSchoolLogo;
    }

    public void setMiddleSchoolLogo(String middleSchoolLogo) {
        this.middleSchoolLogo = middleSchoolLogo;
    }

    public Integer getMiddleSchoolBuildYear() {
        return middleSchoolBuildYear;
    }

    public void setMiddleSchoolBuildYear(Integer middleSchoolBuildYear) {
        this.middleSchoolBuildYear = middleSchoolBuildYear;
    }

    public String getMiddleSchoolCity() {
        return middleSchoolCity;
    }

    public void setMiddleSchoolCity(String middleSchoolCity) {
        this.middleSchoolCity = middleSchoolCity;
    }

    public String getLectureTheme() {
        return lectureTheme;
    }

    public void setLectureTheme(String lectureTheme) {
        this.lectureTheme = lectureTheme;
    }

    public List<SysUniversityTeacher> getTeacherList() {
        return teacherList;
    }

    public void setTeacherList(List<SysUniversityTeacher> teacherList) {
        this.teacherList = teacherList;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this, ToStringStyle.MULTI_LINE_STYLE)
                .append("id", getId())
                .append("middleSchoolId", getMiddleSchoolId())
                .append("lectureId", getLectureId())
                .append("auditStatus", getAuditStatus())
                .append("universityId", getUniversityId())
                .append("universityName", getUniversityName())
                .append("liveTitle", getLiveTitle())
                .append("liveTopic", getLiveTopic())
                .append("lecturer", getLecturer())
                .append("liveTime", getLiveTime())
                .append("status", getStatus())
                .append("lineLength", getLineLength())
                .append("liveUrl", getLiveUrl())
                .append("viewerCount", getViewerCount())
                .append("maxViewers", getMaxViewers())
                .append("description", getDescription())
                .append("startTime", getStartTime())
                .append("endTime", getEndTime())
                .append("createBy", getCreateBy())
                .append("createTime", getCreateTime())
                .append("updateBy", getUpdateBy())
                .append("updateTime", getUpdateTime())
                .append("remark", getRemark())
                .append("teacherId", getTeacherId())
                .append("collegeId", getCollegeId())
                .append("teacherName", getTeacherName())
                .append("teacherPosition", getTeacherPosition())
                .append("teacherField", getTeacherField())
                .append("teacherStatus", getTeacherStatus())
                .append("middleSchoolName", getMiddleSchoolName())
                .append("middleSchoolAddress", getMiddleSchoolAddress())
                .append("middleSchoolPhone", getMiddleSchoolPhone())
                .append("middleSchoolEmail", getMiddleSchoolEmail())
                .append("middleSchoolLogo", getMiddleSchoolLogo())
                .append("middleSchoolBuildYear", getMiddleSchoolBuildYear())
                .append("middleSchoolCity", getMiddleSchoolCity())
                .toString();
    }
}
