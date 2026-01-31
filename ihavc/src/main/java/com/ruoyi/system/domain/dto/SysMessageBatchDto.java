package com.ruoyi.system.domain.dto;

import com.fasterxml.jackson.annotation.JsonFormat;
import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;

import java.util.Date;
import java.util.List;

/**
 * 批量消息发送DTO
 * 
 * @author ruoyi
 */
@ApiModel("批量消息发送对象")
public class SysMessageBatchDto
{
    /** 消息标题 */
    @ApiModelProperty("消息标题")
    private String title;

    /** 消息内容 */
    @ApiModelProperty("消息内容")
    private String content;

    /** 消息类型 */
    @ApiModelProperty("消息类型")
    private String type;

    /** 消息是否重要(0 非重要， 1 重要) */
    @ApiModelProperty("消息是否重要(0 非重要， 1 重要)")
    private String important;

    /** 发送者 */
    @ApiModelProperty("发送者")
    private String fromUser;

    /** 宣讲会id */
    @ApiModelProperty("宣讲会id")
    private Long lectureId;

    /** 开始时间 */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    @ApiModelProperty("开始时间")
    private Date startTime;

    /** 结束时间 */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    @ApiModelProperty("结束时间")
    private Date endTime;

    /** 接收者列表 */
    @ApiModelProperty("接收者列表")
    private List<Recipient> recipients;

    /**
     * 接收者信息
     */
    @ApiModel("接收者信息")
    public static class Recipient
    {
        /** 接收用户id */
        @ApiModelProperty("接收用户id")
        private Long toId;

        /** 接收用户名称 */
        @ApiModelProperty("接收用户名称")
        private String toName;

        /** 接收用户类型（0高校 1学院 2中学 3个人 4审核员） */
        @ApiModelProperty("接收用户类型（0高校 1学院 2中学 3个人 4审核员）")
        private String toDept;

        public Long getToId()
        {
            return toId;
        }

        public void setToId(Long toId)
        {
            this.toId = toId;
        }

        public String getToName()
        {
            return toName;
        }

        public void setToName(String toName)
        {
            this.toName = toName;
        }

        public String getToDept()
        {
            return toDept;
        }

        public void setToDept(String toDept)
        {
            this.toDept = toDept;
        }
    }

    public String getTitle()
    {
        return title;
    }

    public void setTitle(String title)
    {
        this.title = title;
    }

    public String getContent()
    {
        return content;
    }

    public void setContent(String content)
    {
        this.content = content;
    }

    public String getType()
    {
        return type;
    }

    public void setType(String type)
    {
        this.type = type;
    }

    public String getImportant()
    {
        return important;
    }

    public void setImportant(String important)
    {
        this.important = important;
    }

    public String getFromUser()
    {
        return fromUser;
    }

    public void setFromUser(String fromUser)
    {
        this.fromUser = fromUser;
    }

    public Long getLectureId()
    {
        return lectureId;
    }

    public void setLectureId(Long lectureId)
    {
        this.lectureId = lectureId;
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

    public List<Recipient> getRecipients()
    {
        return recipients;
    }

    public void setRecipients(List<Recipient> recipients)
    {
        this.recipients = recipients;
    }
}
