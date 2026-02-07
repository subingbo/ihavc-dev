package com.ruoyi.system.service.impl;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.system.mapper.SysOpenTeacherMapper;
import com.ruoyi.system.domain.SysOpenTeacher;
import com.ruoyi.system.service.ISysOpenTeacherService;

/**
 * 开放日老师关联表Service业务层处理
 * 
 * @author ruoyi
 * @date 2026-02-03
 */
@Service
public class SysOpenTeacherServiceImpl implements ISysOpenTeacherService 
{
    @Autowired
    private SysOpenTeacherMapper sysOpenTeacherMapper;

    /**
     * 查询开放日老师关联表
     * 
     * @param openId 开放日老师关联表主键
     * @return 开放日老师关联表
     */
    @Override
    public SysOpenTeacher selectSysOpenTeacherByOpenId(Long openId)
    {
        return sysOpenTeacherMapper.selectSysOpenTeacherByOpenId(openId);
    }

    /**
     * 查询开放日老师关联表列表
     * 
     * @param sysOpenTeacher 开放日老师关联表
     * @return 开放日老师关联表
     */
    @Override
    public List<SysOpenTeacher> selectSysOpenTeacherList(SysOpenTeacher sysOpenTeacher)
    {
        return sysOpenTeacherMapper.selectSysOpenTeacherList(sysOpenTeacher);
    }

    /**
     * 新增开放日老师关联表
     * 
     * @param sysOpenTeacher 开放日老师关联表
     * @return 结果
     */
    @Override
    public int insertSysOpenTeacher(SysOpenTeacher sysOpenTeacher)
    {
        return sysOpenTeacherMapper.insertSysOpenTeacher(sysOpenTeacher);
    }

    /**
     * 修改开放日老师关联表
     * 
     * @param sysOpenTeacher 开放日老师关联表
     * @return 结果
     */
    @Override
    public int updateSysOpenTeacher(SysOpenTeacher sysOpenTeacher)
    {
        return sysOpenTeacherMapper.updateSysOpenTeacher(sysOpenTeacher);
    }

    /**
     * 批量删除开放日老师关联表
     * 
     * @param openIds 需要删除的开放日老师关联表主键
     * @return 结果
     */
    @Override
    public int deleteSysOpenTeacherByOpenIds(Long[] openIds)
    {
        return sysOpenTeacherMapper.deleteSysOpenTeacherByOpenIds(openIds);
    }

    /**
     * 删除开放日老师关联表信息
     * 
     * @param openId 开放日老师关联表主键
     * @return 结果
     */
    @Override
    public int deleteSysOpenTeacherByOpenId(Long openId)
    {
        return sysOpenTeacherMapper.deleteSysOpenTeacherByOpenId(openId);
    }

    /**
     * 批量新增开放日老师关联
     */
    @Override
    public int batchInsertSysOpenTeacher(Long openId, Long[] teacherIds)
    {
        int rows = 0;
        for (Long teacherId : teacherIds)
        {
            SysOpenTeacher sysOpenTeacher = new SysOpenTeacher();
            sysOpenTeacher.setOpenId(openId);
            sysOpenTeacher.setTeacherId(teacherId);
            // 检查是否已存在关联
            SysOpenTeacher existing = sysOpenTeacherMapper.selectSysOpenTeacherByOpenIdAndTeacherId(openId, teacherId);
            if (existing == null) {
                rows += sysOpenTeacherMapper.insertSysOpenTeacher(sysOpenTeacher);
            }
        }
        return rows;
    }
    
    /**
     * 删除特定开放日下的特定老师关联关系
     * 
     * @param openDayId 开放日ID
     * @param teacherId 教师ID
     * @return 删除的记录数
     */
    @Override
    public int deleteSysOpenTeacherByOpenDayAndTeacherId(Long openDayId, Long teacherId)
    {
        return sysOpenTeacherMapper.deleteSysOpenTeacherByOpenDayAndTeacherId(openDayId, teacherId);
    }
}
