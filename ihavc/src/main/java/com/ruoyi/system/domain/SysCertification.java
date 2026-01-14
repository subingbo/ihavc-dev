package com.ruoyi.system.domain;

import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;

/**
 * 认证资料对象 sys_certification
 * 
 * @author ruoyi
 * @date 2025-12-21
 */
public class SysCertification extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 认证资料id */
    private Long certId;

    /** 所属的消息id */
    @Excel(name = "所属的消息id")
    private Long messageId;

    /** 资料名称 */
    @Excel(name = "资料名称")
    private String certName;

    /** 文件存储路径 */
    @Excel(name = "文件存储路径")
    private String filePath;

    /** 文件类型 */
    @Excel(name = "文件类型")
    private String fileType;

    /** 上传用户名称 */
    @Excel(name = "上传用户名称")
    private String uploadUser;

    /** 上传用户id */
    @Excel(name = "上传用户id")
    private Long uploadUserId;

    public void setCertId(Long certId) 
    {
        this.certId = certId;
    }

    public Long getCertId() 
    {
        return certId;
    }

    public void setMessageId(Long messageId) 
    {
        this.messageId = messageId;
    }

    public Long getMessageId() 
    {
        return messageId;
    }

    public void setCertName(String certName) 
    {
        this.certName = certName;
    }

    public String getCertName() 
    {
        return certName;
    }

    public void setFilePath(String filePath) 
    {
        this.filePath = filePath;
    }

    public String getFilePath() 
    {
        return filePath;
    }

    public void setFileType(String fileType) 
    {
        this.fileType = fileType;
    }

    public String getFileType() 
    {
        return fileType;
    }

    public void setUploadUser(String uploadUser) 
    {
        this.uploadUser = uploadUser;
    }

    public String getUploadUser() 
    {
        return uploadUser;
    }

    public void setUploadUserId(Long uploadUserId) 
    {
        this.uploadUserId = uploadUserId;
    }

    public Long getUploadUserId() 
    {
        return uploadUserId;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this, ToStringStyle.MULTI_LINE_STYLE)
            .append("certId", getCertId())
            .append("messageId", getMessageId())
            .append("certName", getCertName())
            .append("filePath", getFilePath())
            .append("fileType", getFileType())
            .append("uploadUser", getUploadUser())
            .append("uploadUserId", getUploadUserId())
            .append("createTime", getCreateTime())
            .append("createBy", getCreateBy())
            .append("updateTime", getUpdateTime())
            .append("updateBy", getUpdateBy())
            .toString();
    }
}
