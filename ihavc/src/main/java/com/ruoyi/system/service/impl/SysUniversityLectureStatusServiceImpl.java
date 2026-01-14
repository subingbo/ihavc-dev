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
     * @param universityId 院校报名中学宣讲会的状态表主键
     * @return 院校报名中学宣讲会的状态表
     */
    @Override
    public SysUniversityLectureStatus selectSysUniversityLectureStatusByUniversityId(Long universityId)
    {
        return sysUniversityLectureStatusMapper.selectSysUniversityLectureStatusByUniversityId(universityId);
    }

    /**
     * 根据院校id和宣讲会id查询报名状态
     * 
     * @param universityId 院校id
     * @param lectureId 宣讲会id
     * @return 报名状态
     */
    @Override
    public SysUniversityLectureStatus selectByUniversityIdAndLectureId(@Param("universityId") Long universityId, @Param("lectureId") Long lectureId)
    {
        return sysUniversityLectureStatusMapper.selectByUniversityIdAndLectureId(universityId, lectureId);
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
     * @param universityIds 需要删除的院校报名中学宣讲会的状态表主键
     * @return 结果
     */
    @Override
    public int deleteSysUniversityLectureStatusByUniversityIds(Long[] universityIds)
    {
        return sysUniversityLectureStatusMapper.deleteSysUniversityLectureStatusByUniversityIds(universityIds);
    }

    /**
     * 删除院校报名中学宣讲会的状态表信息
     * 
     * @param universityId 院校报名中学宣讲会的状态表主键
     * @return 结果
     */
    @Override
    public int deleteSysUniversityLectureStatusByUniversityId(Long universityId)
    {
        return sysUniversityLectureStatusMapper.deleteSysUniversityLectureStatusByUniversityId(universityId);
    }
}
