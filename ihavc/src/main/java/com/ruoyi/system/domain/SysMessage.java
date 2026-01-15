package com.ruoyi.system.domain;

import java.util.Date;
import com.fasterxml.jackson.annotation.JsonFormat;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;

/**
 * 消息对象 sys_message
 * 
 * @author ruoyi
 * @date 2025-12-20
 */
public class SysMessage extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 消息id */
    @Excel(name = "消息id")
    private Long messageId;

    /** 消息标题 */
    @Excel(name = "消息标题")
    private String title;

    /** 消息内容 */
    @Excel(name = "消息内容")
    private String content;

    /** 消息类型 */
    @Excel(name = "消息类型")
    private String type;

    /** 消息是否重要(0 非重要， 1 重要) */
    @Excel(name = "消息是否重要(0 非重要， 1 重要)")
    private String important;

    /** 消息状态（0未读 1已读） */
    @Excel(name = "消息状态", readConverterExp = "0=未读,1=已读")
    private String status;

    /** 处理状态（0为未处理，1为已处理） */
    @Excel(name = "处理状态", readConverterExp = "0=为未处理，1为已处理")
    private String handleStatus;

    /** 接收用户类型（0高校 1学院 2中学 3个人 4审核员） */
    @Excel(name = "接收用户类型", readConverterExp = "0=高校,1=学院,2=中学,3=个人,4=审核员")
    private String toDept;

    /** 接收用户名称 */
    @Excel(name = "接收用户名称")
    private String toName;

    /** 接收用户id */
    @Excel(name = "接收用户id")
    private Long toId;

    /** 发送者 */
    @Excel(name = "发送者")
    private String fromUser;

    /** 发送者单位id(在报名业务中存储高校id) */
    @Excel(name = "发送者单位id")
    private Long fromDeptId;

    /** 直播间id(用于审核报名) */
    @Excel(name = "直播间id")
    private Long liveId;

    /** 宣讲会id */
    @Excel(name = "宣讲会id")
    private Long lectureId;

    /** 开始时间 */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    @Excel(name = "开始时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date startTime;

    /** 结束时间 */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    @Excel(name = "结束时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date endTime;

    public void setMessageId(Long messageId) 
    {
        this.messageId = messageId;
    }

    public Long getMessageId() 
    {
        return messageId;
    }

    public void setTitle(String title) 
    {
        this.title = title;
    }

    public String getTitle() 
    {
        return title;
    }

    public void setContent(String content) 
    {
        this.content = content;
    }

    public String getContent() 
    {
        return content;
    }

    public void setType(String type) 
    {
        this.type = type;
    }

    public String getType() 
    {
        return type;
    }

    public void setImportant(String important) 
    {
        this.important = important;
    }

    public String getImportant() 
    {
        return important;
    }

    public void setStatus(String status) 
    {
        this.status = status;
    }

    public String getStatus() 
    {
        return status;
    }

    public void setHandleStatus(String handleStatus) 
    {
        this.handleStatus = handleStatus;
    }

    public String getHandleStatus() 
    {
        return handleStatus;
    }

    public void setToDept(String toDept) 
    {
        this.toDept = toDept;
    }

    public String getToDept() 
    {
        return toDept;
    }

    public void setToName(String toName) 
    {
        this.toName = toName;
    }

    public String getToName() 
    {
        return toName;
    }

    public void setToId(Long toId) 
    {
        this.toId = toId;
    }

    public Long getToId() 
    {
        return toId;
    }

    public void setFromUser(String fromUser) 
    {
        this.fromUser = fromUser;
    }

    public String getFromUser() 
    {
        return fromUser;
    }

    public void setFromDeptId(Long fromDeptId) 
    {
        this.fromDeptId = fromDeptId;
    }

    public Long getFromDeptId() 
    {
        return fromDeptId;
    }

    public void setLiveId(Long liveId) 
    {
        this.liveId = liveId;
    }

    public Long getLiveId() 
    {
        return liveId;
    }

    public void setLectureId(Long lectureId) 
    {
        this.lectureId = lectureId;
    }

    public Long getLectureId() 
    {
        return lectureId;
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

    @Override
    public String toString() {
        return new ToStringBuilder(this, ToStringStyle.MULTI_LINE_STYLE)
            .append("messageId", getMessageId())
            .append("title", getTitle())
            .append("content", getContent())
            .append("type", getType())
            .append("important", getImportant())
            .append("status", getStatus())
            .append("handleStatus", getHandleStatus())
            .append("toDept", getToDept())
            .append("toName", getToName())
            .append("toId", getToId())
            .append("fromUser", getFromUser())
            .append("fromDeptId", getFromDeptId())
            .append("liveId", getLiveId())
            .append("lectureId", getLectureId())
            .append("startTime", getStartTime())
            .append("endTime", getEndTime())
            .append("createTime", getCreateTime())
            .append("createBy", getCreateBy())
            .append("updateTime", getUpdateTime())
            .append("updateBy", getUpdateBy())
            .toString();
    }
}
