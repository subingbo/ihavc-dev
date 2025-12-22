package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.SysTeacherQueue;

/**
 * 学生咨询老师排队Service接口
 * 
 * @author ruoyi
 * @date 2025-12-22
 */
public interface ISysTeacherQueueService 
{
    /**
     * 查询学生咨询老师排队
     * 
     * @param id 学生咨询老师排队主键
     * @return 学生咨询老师排队
     */
    public SysTeacherQueue selectSysTeacherQueueById(Long id);

    /**
     * 查询学生咨询老师排队列表
     * 
     * @param sysTeacherQueue 学生咨询老师排队
     * @return 学生咨询老师排队集合
     */
    public List<SysTeacherQueue> selectSysTeacherQueueList(SysTeacherQueue sysTeacherQueue);

    /**
     * 新增学生咨询老师排队
     * 
     * @param sysTeacherQueue 学生咨询老师排队
     * @return 结果
     */
    public int insertSysTeacherQueue(SysTeacherQueue sysTeacherQueue);

    /**
     * 修改学生咨询老师排队
     * 
     * @param sysTeacherQueue 学生咨询老师排队
     * @return 结果
     */
    public int updateSysTeacherQueue(SysTeacherQueue sysTeacherQueue);

    /**
     * 批量删除学生咨询老师排队
     * 
     * @param ids 需要删除的学生咨询老师排队主键集合
     * @return 结果
     */
    public int deleteSysTeacherQueueByIds(Long[] ids);

    /**
     * 删除学生咨询老师排队信息
     * 
     * @param id 学生咨询老师排队主键
     * @return 结果
     */
    public int deleteSysTeacherQueueById(Long id);

    /**
     * 学生加入排队
     * 
     * @param liveId 直播间ID
     * @param teacherId 老师ID
     * @return 结果
     */
    public int joinQueue(Long liveId, Long teacherId);

    /**
     * 学生退出排队
     * 
     * @param liveId 直播间ID
     * @param teacherId 老师ID
     * @return 结果
     */
    public int leaveQueue(Long liveId, Long teacherId);

    /**
     * 获取老师的排队列表
     * 
     * @param liveId 直播间ID
     * @param teacherId 老师ID
     * @return 排队列表
     */
    public List<SysTeacherQueue> getTeacherQueueList(Long liveId, Long teacherId);

    /**
     * 获取老师当前排队人数
     * 
     * @param liveId 直播间ID
     * @param teacherId 老师ID
     * @return 排队人数
     */
    public int getQueueCount(Long liveId, Long teacherId);

    /**
     * 开始咨询(老师调用)
     * 创建WebRTC房间和推流地址
     * 
     * @param queueId 排队记录ID
     * @return 咨询信息(包含WebRTC房间ID和播放地址)
     */
    public SysTeacherQueue startConsulting(Long queueId);

    /**
     * 结束咨询
     * 
     * @param queueId 排队记录ID
     * @return 结果
     */
    public int endConsulting(Long queueId);
}
