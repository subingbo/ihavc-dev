package com.ruoyi.system.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.system.mapper.SysOpenliveTeacherMapper;
import com.ruoyi.system.domain.SysOpenliveTeacher;
import com.ruoyi.system.service.ISysOpenliveTeacherService;

/**
 * 开放日直播间和老师的关联表Service业务层处理
 * 
 * @author ruoyi
 * @date 2026-02-08
 */
@Service
public class SysOpenliveTeacherServiceImpl implements ISysOpenliveTeacherService 
{
    @Autowired
    private SysOpenliveTeacherMapper sysOpenliveTeacherMapper;

    /**
     * 查询开放日直播间和老师的关联表
     * 
     * @param openLiveId 开放日直播间和老师的关联表主键
     * @return 开放日直播间和老师的关联表
     */
    @Override
    public SysOpenliveTeacher selectSysOpenliveTeacherByOpenLiveId(Long openLiveId)
    {
        return sysOpenliveTeacherMapper.selectSysOpenliveTeacherByOpenLiveId(openLiveId);
    }

    /**
     * 查询开放日直播间和老师的关联表列表
     * 
     * @param sysOpenliveTeacher 开放日直播间和老师的关联表
     * @return 开放日直播间和老师的关联表
     */
    @Override
    public List<SysOpenliveTeacher> selectSysOpenliveTeacherList(SysOpenliveTeacher sysOpenliveTeacher)
    {
        return sysOpenliveTeacherMapper.selectSysOpenliveTeacherList(sysOpenliveTeacher);
    }

    /**
     * 新增开放日直播间和老师的关联表
     * 
     * @param sysOpenliveTeacher 开放日直播间和老师的关联表
     * @return 结果
     */
    @Override
    public int insertSysOpenliveTeacher(SysOpenliveTeacher sysOpenliveTeacher)
    {
        sysOpenliveTeacher.setCreateTime(DateUtils.getNowDate());
        return sysOpenliveTeacherMapper.insertSysOpenliveTeacher(sysOpenliveTeacher);
    }

    /**
     * 修改开放日直播间和老师的关联表
     * 
     * @param sysOpenliveTeacher 开放日直播间和老师的关联表
     * @return 结果
     */
    @Override
    public int updateSysOpenliveTeacher(SysOpenliveTeacher sysOpenliveTeacher)
    {
        sysOpenliveTeacher.setUpdateTime(DateUtils.getNowDate());
        return sysOpenliveTeacherMapper.updateSysOpenliveTeacher(sysOpenliveTeacher);
    }

    /**
     * 批量删除开放日直播间和老师的关联表
     * 
     * @param openLiveIds 需要删除的开放日直播间和老师的关联表主键
     * @return 结果
     */
    @Override
    public int deleteSysOpenliveTeacherByOpenLiveIds(Long[] openLiveIds)
    {
        return sysOpenliveTeacherMapper.deleteSysOpenliveTeacherByOpenLiveIds(openLiveIds);
    }

    /**
     * 删除开放日直播间和老师的关联表信息
     * 
     * @param openLiveId 开放日直播间和老师的关联表主键
     * @return 结果
     */
    @Override
    public int deleteSysOpenliveTeacherByOpenLiveId(Long openLiveId)
    {
        return sysOpenliveTeacherMapper.deleteSysOpenliveTeacherByOpenLiveId(openLiveId);
    }
}
