package com.ruoyi.system.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import com.ruoyi.common.utils.SecurityUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import com.ruoyi.system.mapper.SysTeacherQueueMapper;
import com.ruoyi.system.domain.SysTeacherQueue;
import com.ruoyi.system.service.ISysTeacherQueueService;

/**
 * 学生咨询老师排队Service业务层处理
 * 
 * @author ruoyi
 * @date 2025-12-22
 */
@Service
public class SysTeacherQueueServiceImpl implements ISysTeacherQueueService 
{
    @Autowired
    private SysTeacherQueueMapper sysTeacherQueueMapper;

    /**
     * 查询学生咨询老师排队
     * 
     * @param id 学生咨询老师排队主键
     * @return 学生咨询老师排队
     */
    @Override
    public SysTeacherQueue selectSysTeacherQueueById(Long id)
    {
        return sysTeacherQueueMapper.selectSysTeacherQueueById(id);
    }

    /**
     * 查询学生咨询老师排队列表
     * 
     * @param sysTeacherQueue 学生咨询老师排队
     * @return 学生咨询老师排队
     */
    @Override
    public List<SysTeacherQueue> selectSysTeacherQueueList(SysTeacherQueue sysTeacherQueue)
    {
        return sysTeacherQueueMapper.selectSysTeacherQueueList(sysTeacherQueue);
    }

    /**
     * 新增学生咨询老师排队
     * 
     * @param sysTeacherQueue 学生咨询老师排队
     * @return 结果
     */
    @Override
    public int insertSysTeacherQueue(SysTeacherQueue sysTeacherQueue)
    {
        sysTeacherQueue.setCreateTime(DateUtils.getNowDate());
        return sysTeacherQueueMapper.insertSysTeacherQueue(sysTeacherQueue);
    }

    /**
     * 修改学生咨询老师排队
     * 
     * @param sysTeacherQueue 学生咨询老师排队
     * @return 结果
     */
    @Override
    public int updateSysTeacherQueue(SysTeacherQueue sysTeacherQueue)
    {
        sysTeacherQueue.setUpdateTime(DateUtils.getNowDate());
        return sysTeacherQueueMapper.updateSysTeacherQueue(sysTeacherQueue);
    }

    /**
     * 批量删除学生咨询老师排队
     * 
     * @param ids 需要删除的学生咨询老师排队主键
     * @return 结果
     */
    @Override
    public int deleteSysTeacherQueueByIds(Long[] ids)
    {
        return sysTeacherQueueMapper.deleteSysTeacherQueueByIds(ids);
    }

    /**
     * 删除学生咨询老师排队信息
     * 
     * @param id 学生咨询老师排队主键
     * @return 结果
     */
    @Override
    public int deleteSysTeacherQueueById(Long id)
    {
        return sysTeacherQueueMapper.deleteSysTeacherQueueById(id);
    }

    /**
     * 学生加入排队
     * 
     * @param liveId 直播间ID
     * @param teacherId 老师ID
     * @return 结果
     */
    @Override
    @Transactional
    public int joinQueue(Long liveId, Long teacherId)
    {
        Long studentUserId = SecurityUtils.getUserId();
        
        // 检查是否已经在排队
        SysTeacherQueue existQueue = sysTeacherQueueMapper.selectQueueByStudent(liveId, teacherId, studentUserId);
        if (existQueue != null && "waiting".equals(existQueue.getStatus()))
        {
            return 1;
        }
        
        // 获取当前排队人数，计算排队位置
        Integer currentCount = sysTeacherQueueMapper.getQueueCount(liveId, teacherId);
        if (currentCount == null)
        {
            currentCount = 0;
        }
        
        // 创建排队记录
        SysTeacherQueue queue = new SysTeacherQueue();
        queue.setLiveId(liveId);
        queue.setTeacherId(teacherId);
        queue.setStudentUserId(studentUserId);
        queue.setQueuePosition((long) (currentCount + 1));
        queue.setStatus("waiting");
        queue.setJoinTime(DateUtils.getNowDate());
        queue.setCreateTime(DateUtils.getNowDate());
        queue.setCreateBy(SecurityUtils.getUsername());
        
        return sysTeacherQueueMapper.insertSysTeacherQueue(queue);
    }

    /**
     * 学生退出排队
     * 
     * @param liveId 直播间ID
     * @param teacherId 老师ID
     * @return 结果
     */
    @Override
    @Transactional
    public int leaveQueue(Long liveId, Long teacherId)
    {
        Long studentUserId = SecurityUtils.getUserId();
        
        // 查找排队记录
        SysTeacherQueue queue = sysTeacherQueueMapper.selectQueueByStudent(liveId, teacherId, studentUserId);
        if (queue == null)
        {
            return 0;
        }
        
        // 更新状态为已取消
        queue.setStatus("cancelled");
        queue.setEndTime(DateUtils.getNowDate());
        queue.setUpdateTime(DateUtils.getNowDate());
        queue.setUpdateBy(SecurityUtils.getUsername());
        
        return sysTeacherQueueMapper.updateSysTeacherQueue(queue);
    }

    /**
     * 获取老师的排队列表
     * 
     * @param liveId 直播间ID
     * @param teacherId 老师ID
     * @return 排队列表
     */
    @Override
    public List<SysTeacherQueue> getTeacherQueueList(Long liveId, Long teacherId)
    {
        return sysTeacherQueueMapper.selectTeacherQueueList(liveId, teacherId);
    }

    /**
     * 获取老师当前排队人数
     * 
     * @param liveId 直播间ID
     * @param teacherId 老师ID
     * @return 排队人数
     */
    @Override
    public int getQueueCount(Long liveId, Long teacherId)
    {
        Integer count = sysTeacherQueueMapper.getQueueCount(liveId, teacherId);
        return count != null ? count : 0;
    }
}
