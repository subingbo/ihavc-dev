package com.ruoyi.system.mapper;

import java.util.List;
import org.apache.ibatis.annotations.Param;
import com.ruoyi.system.domain.SysTeacherQueue;

/**
 * 学生咨询老师排队Mapper接口
 * 
 * @author ruoyi
 * @date 2025-12-22
 */
public interface SysTeacherQueueMapper 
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
     * 删除学生咨询老师排队
     * 
     * @param id 学生咨询老师排队主键
     * @return 结果
     */
    public int deleteSysTeacherQueueById(Long id);

    /**
     * 批量删除学生咨询老师排队
     * 
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteSysTeacherQueueByIds(Long[] ids);

    /**
     * 查询学生在指定老师的排队记录
     * 
     * @param liveId 直播间ID
     * @param teacherId 老师ID
     * @param studentUserId 学生ID
     * @return 排队记录
     */
    public SysTeacherQueue selectQueueByStudent(@Param("liveId") Long liveId, @Param("teacherId") Long teacherId, @Param("studentUserId") Long studentUserId);

    /**
     * 获取老师当前排队人数
     * 
     * @param liveId 直播间ID
     * @param teacherId 老师ID
     * @return 排队人数
     */
    public Integer getQueueCount(@Param("liveId") Long liveId, @Param("teacherId") Long teacherId);

    /**
     * 获取老师的排队列表
     * 
     * @param liveId 直播间ID
     * @param teacherId 老师ID
     * @return 排队列表
     */
    public List<SysTeacherQueue> selectTeacherQueueList(@Param("liveId") Long liveId, @Param("teacherId") Long teacherId);
}
