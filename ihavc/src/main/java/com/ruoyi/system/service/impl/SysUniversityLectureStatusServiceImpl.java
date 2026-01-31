package com.ruoyi.system.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import org.apache.ibatis.annotations.Param;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.system.mapper.SysUniversityLectureStatusMapper;
import com.ruoyi.system.domain.SysUniversityLectureStatus;
import com.ruoyi.system.service.ISysUniversityLectureStatusService;

/**
 * 院校报名中学宣讲会的状态表Service业务层处理
 * 
 * @author ruoyi
 * @date 2025-12-27
 */
@Service
public class SysUniversityLectureStatusServiceImpl implements ISysUniversityLectureStatusService 
{
    @Autowired
    private SysUniversityLectureStatusMapper sysUniversityLectureStatusMapper;

    /**
     * 查询院校报名中学宣讲会的状态表
     * 
     * @param liveId 院校直播间id
     * @return 院校报名中学宣讲会的状态表
     */
    @Override
    public SysUniversityLectureStatus selectSysUniversityLectureStatusByLiveId(Long liveId)
    {
        return sysUniversityLectureStatusMapper.selectSysUniversityLectureStatusByLiveId(liveId);
    }

    /**
     * 根据院校直播间id和宣讲会id查询报名状态
     * 
     * @param liveId 院校直播间id
     * @param lectureId 宣讲会id
     * @return 报名状态
     */
    @Override
    public SysUniversityLectureStatus selectByLiveIdAndLectureId(@Param("liveId") Long liveId, @Param("lectureId") Long lectureId)
    {
        return sysUniversityLectureStatusMapper.selectByLiveIdAndLectureId(liveId, lectureId);
    }

    /**
     * 查询院校报名中学宣讲会的状态表列表
     * 
     * @param sysUniversityLectureStatus 院校报名中学宣讲会的状态表
     * @return 院校报名中学宣讲会的状态表
     */
    @Override
    public List<SysUniversityLectureStatus> selectSysUniversityLectureStatusList(SysUniversityLectureStatus sysUniversityLectureStatus)
    {
        return sysUniversityLectureStatusMapper.selectSysUniversityLectureStatusList(sysUniversityLectureStatus);
    }

    /**
     * 新增院校报名中学宣讲会的状态表
     * 
     * @param sysUniversityLectureStatus 院校报名中学宣讲会的状态表
     * @return 结果
     */
    @Override
    public int insertSysUniversityLectureStatus(SysUniversityLectureStatus sysUniversityLectureStatus)
    {
        sysUniversityLectureStatus.setCreateTime(DateUtils.getNowDate());
        return sysUniversityLectureStatusMapper.insertSysUniversityLectureStatus(sysUniversityLectureStatus);
    }

    /**
     * 修改院校报名中学宣讲会的状态表
     * 
     * @param sysUniversityLectureStatus 院校报名中学宣讲会的状态表
     * @return 结果
     */
    @Override
    public int updateSysUniversityLectureStatus(SysUniversityLectureStatus sysUniversityLectureStatus)
    {
        sysUniversityLectureStatus.setUpdateTime(DateUtils.getNowDate());
        return sysUniversityLectureStatusMapper.updateSysUniversityLectureStatus(sysUniversityLectureStatus);
    }

    /**
     * 批量删除院校报名中学宣讲会的状态表
     * 
     * @param liveIds 需要删除的院校直播间id集合
     * @return 结果
     */
    @Override
    public int deleteSysUniversityLectureStatusByLiveIds(Long[] liveIds)
    {
        return sysUniversityLectureStatusMapper.deleteSysUniversityLectureStatusByLiveIds(liveIds);
    }

    /**
     * 删除院校报名中学宣讲会的状态表信息
     * 
     * @param liveId 院校直播间id
     * @return 结果
     */
    @Override
    public int deleteSysUniversityLectureStatusByLiveId(Long liveId)
    {
        return sysUniversityLectureStatusMapper.deleteSysUniversityLectureStatusByLiveId(liveId);
    }
}
