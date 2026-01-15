package com.ruoyi.system.domain.vo;

import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;

/**
 * 中学审核高校报名请求VO
 * 
 * @author ruoyi
 */
@ApiModel("中学审核高校报名请求VO")
public class ReviewSignUpVo
{
    @ApiModelProperty(value = "消息ID", required = true)
    private Long messageId;

    @ApiModelProperty(value = "是否同意(true同意/false拒绝)", required = true)
    private Boolean approved;

    @ApiModelProperty(value = "拒绝原因(拒绝时必填)")
    private String reason;

    public Long getMessageId() {
        return messageId;
    }

    public void setMessageId(Long messageId) {
        this.messageId = messageId;
    }

    public Boolean getApproved() {
        return approved;
    }

    public void setApproved(Boolean approved) {
        this.approved = approved;
    }

    public String getReason() {
        return reason;
    }

    public void setReason(String reason) {
        this.reason = reason;
    }
}
