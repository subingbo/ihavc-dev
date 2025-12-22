package com.ruoyi.system.service.impl;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.ArrayList;
import com.ruoyi.common.utils.StringUtils;
import org.springframework.transaction.annotation.Transactional;
import com.ruoyi.system.domain.SysUniversityTeacher;
import com.ruoyi.system.mapper.SysLiveTeacherMapper;
import com.ruoyi.system.domain.SysLiveTeacher;
import com.ruoyi.system.service.ISysLiveTeacherService;

/**
 * 宣讲会直播间和院校老师的关联表Service业务层处理
 * 
 * @author ruoyi
 * @date 2025-12-22
 */
@Service
public class SysLiveTeacherServiceImpl implements ISysLiveTeacherService 
{
    @Autowired
    private SysLiveTeacherMapper sysLiveTeacherMapper;

    /**
     * 查询宣讲会直播间和院校老师的关联表
     * 
     * @param liveId 宣讲会直播间和院校老师的关联表主键
     * @return 宣讲会直播间和院校老师的关联表
     */
    @Override
    public SysLiveTeacher selectSysLiveTeacherByLiveId(Long liveId)
    {
        return sysLiveTeacherMapper.selectSysLiveTeacherByLiveId(liveId);
    }

    /**
     * 查询宣讲会直播间和院校老师的关联表列表
     * 
     * @param sysLiveTeacher 宣讲会直播间和院校老师的关联表
     * @return 宣讲会直播间和院校老师的关联表
     */
    @Override
    public List<SysLiveTeacher> selectSysLiveTeacherList(SysLiveTeacher sysLiveTeacher)
    {
        return sysLiveTeacherMapper.selectSysLiveTeacherList(sysLiveTeacher);
    }

    /**
     * 新增宣讲会直播间和院校老师的关联表
     * 
     * @param sysLiveTeacher 宣讲会直播间和院校老师的关联表
     * @return 结果
     */
    @Transactional
    @Override
    public int insertSysLiveTeacher(SysLiveTeacher sysLiveTeacher)
    {
        int rows = sysLiveTeacherMapper.insertSysLiveTeacher(sysLiveTeacher);
        insertSysUniversityTeacher(sysLiveTeacher);
        return rows;
    }

    /**
     * 修改宣讲会直播间和院校老师的关联表
     * 
     * @param sysLiveTeacher 宣讲会直播间和院校老师的关联表
     * @return 结果
     */
    @Transactional
    @Override
    public int updateSysLiveTeacher(SysLiveTeacher sysLiveTeacher)
    {
        sysLiveTeacherMapper.deleteSysUniversityTeacherByTeacherId(sysLiveTeacher.getLiveId());
        insertSysUniversityTeacher(sysLiveTeacher);
        return sysLiveTeacherMapper.updateSysLiveTeacher(sysLiveTeacher);
    }

    /**
     * 批量删除宣讲会直播间和院校老师的关联表
     * 
     * @param liveIds 需要删除的宣讲会直播间和院校老师的关联表主键
     * @return 结果
     */
    @Transactional
    @Override
    public int deleteSysLiveTeacherByLiveIds(Long[] liveIds)
    {
        sysLiveTeacherMapper.deleteSysUniversityTeacherByTeacherIds(liveIds);
        return sysLiveTeacherMapper.deleteSysLiveTeacherByLiveIds(liveIds);
    }

    /**
     * 删除宣讲会直播间和院校老师的关联表信息
     * 
     * @param liveId 宣讲会直播间和院校老师的关联表主键
     * @return 结果
     */
    @Transactional
    @Override
    public int deleteSysLiveTeacherByLiveId(Long liveId)
    {
        sysLiveTeacherMapper.deleteSysUniversityTeacherByTeacherId(liveId);
        return sysLiveTeacherMapper.deleteSysLiveTeacherByLiveId(liveId);
    }

    /**
     * 新增院校老师信息
     * 
     * @param sysLiveTeacher 宣讲会直播间和院校老师的关联表对象
     */
    public void insertSysUniversityTeacher(SysLiveTeacher sysLiveTeacher)
    {
        List<SysUniversityTeacher> sysUniversityTeacherList = sysLiveTeacher.getSysUniversityTeacherList();
        Long liveId = sysLiveTeacher.getLiveId();
        if (StringUtils.isNotNull(sysUniversityTeacherList))
        {
            List<SysUniversityTeacher> list = new ArrayList<SysUniversityTeacher>();
            for (SysUniversityTeacher sysUniversityTeacher : sysUniversityTeacherList)
            {
                sysUniversityTeacher.setTeacherId(liveId);
                list.add(sysUniversityTeacher);
            }
            if (list.size() > 0)
            {
                sysLiveTeacherMapper.batchSysUniversityTeacher(list);
            }
        }
    }
}
