package com.ruoyi.system.domain;

import java.util.Date;
import com.fasterxml.jackson.annotation.JsonFormat;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;

/**
 * 开放日直播间对象 sys_open_liveRoom
 * 
 * @author ruoyi
 * @date 2026-02-08
 */
public class SysOpenLiveroom extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 开放日学院直播间id */
    private Long id;

    /** 学院id */
    private Long collegeId;

    /** 学院名称 */
    @Excel(name = "学院名称")
    private String collegeName;

    /** 院校id */
    @Excel(name = "院校id")
    private Long universityId;

    /** 院校名称(所属单位名称) */
    @Excel(name = "院校名称(所属单位名称)")
    private String universityName;

    /** 直播类型 */
    @Excel(name = "直播类型")
    private String liveType;

    /** 直播负责人 */
    @Excel(name = "直播负责人")
    private String leader;

    /** 直播描述 */
    @Excel(name = "直播描述")
    private String description;

    /** 主播姓名 */
    @Excel(name = "主播姓名")
    private String userName;

    /** 主播用户ID */
    @Excel(name = "主播用户ID")
    private Long userId;

    /** 直播标题 */
    @Excel(name = "直播标题")
    private String title;

    /** 封面URL */
    @Excel(name = "封面URL")
    private String coverUrl;

    /** 推流密钥 */
    @Excel(name = "推流密钥")
    private String streamKey;

    /** 推流地址 */
    @Excel(name = "推流地址")
    private String streamUrl;

    /** HLS播放地址 */
    @Excel(name = "HLS播放地址")
    private String hlsUrl;

    /** HTTP-FLV播放地址 */
    @Excel(name = "HTTP-FLV播放地址")
    private String flvUrl;

    /** 状态：0未开播 1直播中 2直播结束 */
    @Excel(name = "状态：0未开播 1直播中 2直播结束")
    private Long status;

    /** 观看人数 */
    @Excel(name = "观看人数")
    private Long viewCount;

    /** 点赞数 */
    @Excel(name = "点赞数")
    private Long likeCount;

    /** 开播时间 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "开播时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date startTime;

    /** 结束时间 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "结束时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date endTime;

    public void setId(Long id) 
    {
        this.id = id;
    }

    public Long getId() 
    {
        return id;
    }

    public void setCollegeId(Long collegeId) 
    {
        this.collegeId = collegeId;
    }

    public Long getCollegeId() 
    {
        return collegeId;
    }

    public void setCollegeName(String collegeName) 
    {
        this.collegeName = collegeName;
    }

    public String getCollegeName() 
    {
        return collegeName;
    }

    public void setUniversityId(Long universityId) 
    {
        this.universityId = universityId;
    }

    public Long getUniversityId() 
    {
        return universityId;
    }

    public void setUniversityName(String universityName) 
    {
        this.universityName = universityName;
    }

    public String getUniversityName() 
    {
        return universityName;
    }

    public void setLiveType(String liveType) 
    {
        this.liveType = liveType;
    }

    public String getLiveType() 
    {
        return liveType;
    }

    public void setLeader(String leader) 
    {
        this.leader = leader;
    }

    public String getLeader() 
    {
        return leader;
    }

    public void setDescription(String description) 
    {
        this.description = description;
    }

    public String getDescription() 
    {
        return description;
    }

    public void setUserName(String userName) 
    {
        this.userName = userName;
    }

    public String getUserName() 
    {
        return userName;
    }

    public void setUserId(Long userId) 
    {
        this.userId = userId;
    }

    public Long getUserId() 
    {
        return userId;
    }

    public void setTitle(String title) 
    {
        this.title = title;
    }

    public String getTitle() 
    {
        return title;
    }

    public void setCoverUrl(String coverUrl) 
    {
        this.coverUrl = coverUrl;
    }

    public String getCoverUrl() 
    {
        return coverUrl;
    }

    public void setStreamKey(String streamKey) 
    {
        this.streamKey = streamKey;
    }

    public String getStreamKey() 
    {
        return streamKey;
    }

    public void setStreamUrl(String streamUrl) 
    {
        this.streamUrl = streamUrl;
    }

    public String getStreamUrl() 
    {
        return streamUrl;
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

    public void setStatus(Long status) 
    {
        this.status = status;
    }

    public Long getStatus() 
    {
        return status;
    }

    public void setViewCount(Long viewCount) 
    {
        this.viewCount = viewCount;
    }

    public Long getViewCount() 
    {
        return viewCount;
    }

    public void setLikeCount(Long likeCount) 
    {
        this.likeCount = likeCount;
    }

    public Long getLikeCount() 
    {
        return likeCount;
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
            .append("id", getId())
            .append("collegeId", getCollegeId())
            .append("collegeName", getCollegeName())
            .append("universityId", getUniversityId())
            .append("universityName", getUniversityName())
            .append("liveType", getLiveType())
            .append("leader", getLeader())
            .append("description", getDescription())
            .append("userName", getUserName())
            .append("userId", getUserId())
            .append("title", getTitle())
            .append("coverUrl", getCoverUrl())
            .append("streamKey", getStreamKey())
            .append("streamUrl", getStreamUrl())
            .append("hlsUrl", getHlsUrl())
            .append("flvUrl", getFlvUrl())
            .append("status", getStatus())
            .append("viewCount", getViewCount())
            .append("likeCount", getLikeCount())
            .append("startTime", getStartTime())
            .append("endTime", getEndTime())
            .append("createTime", getCreateTime())
            .append("createBy", getCreateBy())
            .append("updateTime", getUpdateTime())
            .append("updateBy", getUpdateBy())
            .toString();
    }
}
