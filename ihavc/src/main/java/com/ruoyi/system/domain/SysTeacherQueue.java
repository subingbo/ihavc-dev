package com.ruoyi.system.domain;

import java.util.Date;
import com.fasterxml.jackson.annotation.JsonFormat;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;

/**
 * 学生咨询老师排队对象 sys_teacher_queue
 * 
 * @author ruoyi
 * @date 2025-12-22
 */
public class SysTeacherQueue extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 队列记录ID */
    private Long id;

    /** 直播间ID */
    @Excel(name = "直播间ID")
    private Long liveId;

    /** 老师ID */
    @Excel(name = "老师ID")
    private Long teacherId;

    /** 学生用户ID */
    @Excel(name = "学生用户ID")
    private Long studentUserId;

    /** 排队位置 */
    @Excel(name = "排队位置")
    private Long queuePosition;

    /** 状态(waiting-等待中,consulting-咨询中,completed-已完成,cancelled-已取消) */
    @Excel(name = "状态(waiting-等待中,consulting-咨询中,completed-已完成,cancelled-已取消)")
    private String status;

    /** 加入排队时间 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "加入排队时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date joinTime;

    /** 开始咨询时间 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "开始咨询时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date startTime;

    /** 结束咨询时间 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "结束咨询时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date endTime;

    /** WebRTC房间ID */
    @Excel(name = "WebRTC房间ID")
    private String roomId;

    /** 老师推流密钥 */
    @Excel(name = "老师推流密钥")
    private String teacherStreamKey;

    /** 学生推流密钥 */
    @Excel(name = "学生推流密钥")
    private String studentStreamKey;

    /** RTMP推流地址 */
    @Excel(name = "RTMP推流地址")
    private String rtmpUrl;

    /** HLS播放地址 */
    @Excel(name = "HLS播放地址")
    private String hlsUrl;

    /** FLV播放地址 */
    @Excel(name = "FLV播放地址")
    private String flvUrl;

    public void setId(Long id) 
    {
        this.id = id;
    }

    public Long getId() 
    {
        return id;
    }

    public void setLiveId(Long liveId) 
    {
        this.liveId = liveId;
    }

    public Long getLiveId() 
    {
        return liveId;
    }

    public void setTeacherId(Long teacherId) 
    {
        this.teacherId = teacherId;
    }

    public Long getTeacherId() 
    {
        return teacherId;
    }

    public void setStudentUserId(Long studentUserId) 
    {
        this.studentUserId = studentUserId;
    }

    public Long getStudentUserId() 
    {
        return studentUserId;
    }

    public void setQueuePosition(Long queuePosition) 
    {
        this.queuePosition = queuePosition;
    }

    public Long getQueuePosition() 
    {
        return queuePosition;
    }

    public void setStatus(String status) 
    {
        this.status = status;
    }

    public String getStatus() 
    {
        return status;
    }

    public void setJoinTime(Date joinTime) 
    {
        this.joinTime = joinTime;
    }

    public Date getJoinTime() 
    {
        return joinTime;
    }

    public void setStartTime(Date startTime) 
    {
        this.startTime = startTime;
    }

    public Date getStartTime() 
    {
        return startTime;
    }

    public void setEndTime(Date endTime) 
    {
        this.endTime = endTime;
    }

    public Date getEndTime() 
    {
        return endTime;
    }

    public void setRoomId(String roomId)
    {
        this.roomId = roomId;
    }

    public String getRoomId()
    {
        return roomId;
    }

    public void setTeacherStreamKey(String teacherStreamKey)
    {
        this.teacherStreamKey = teacherStreamKey;
    }

    public String getTeacherStreamKey()
    {
        return teacherStreamKey;
    }

    public void setStudentStreamKey(String studentStreamKey)
    {
        this.studentStreamKey = studentStreamKey;
    }

    public String getStudentStreamKey()
    {
        return studentStreamKey;
    }

    public void setRtmpUrl(String rtmpUrl)
    {
        this.rtmpUrl = rtmpUrl;
    }

    public String getRtmpUrl()
    {
        return rtmpUrl;
    }

    public void setHlsUrl(String hlsUrl)
    {
        this.hlsUrl = hlsUrl;
    }

    public String getHlsUrl()
    {
        return hlsUrl;
    }

    public void setFlvUrl(String flvUrl)
    {
        this.flvUrl = flvUrl;
    }

    public String getFlvUrl()
    {
        return flvUrl;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this, ToStringStyle.MULTI_LINE_STYLE)
            .append("id", getId())
            .append("liveId", getLiveId())
            .append("teacherId", getTeacherId())
            .append("studentUserId", getStudentUserId())
            .append("queuePosition", getQueuePosition())
            .append("status", getStatus())
            .append("joinTime", getJoinTime())
            .append("startTime", getStartTime())
            .append("endTime", getEndTime())
            .append("roomId", getRoomId())
            .append("teacherStreamKey", getTeacherStreamKey())
            .append("studentStreamKey", getStudentStreamKey())
            .append("rtmpUrl", getRtmpUrl())
            .append("hlsUrl", getHlsUrl())
            .append("flvUrl", getFlvUrl())
            .append("createTime", getCreateTime())
            .append("updateTime", getUpdateTime())
            .append("createBy", getCreateBy())
            .append("updateBy", getUpdateBy())
            .toString();
    }
}
