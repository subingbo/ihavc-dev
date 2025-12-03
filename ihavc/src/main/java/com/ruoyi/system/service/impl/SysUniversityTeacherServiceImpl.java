package com.ruoyi.system.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.system.mapper.SysUniversityTeacherMapper;
import com.ruoyi.system.domain.SysUniversityTeacher;
import com.ruoyi.system.service.ISysUniversityTeacherService;

/**
 * 院校老师Service业务层处理
 * 
 * @author ruoyi
 * @date 2025-12-02
 */
@Service
public class SysUniversityTeacherServiceImpl implements ISysUniversityTeacherService 
{
    @Autowired
    private SysUniversityTeacherMapper sysUniversityTeacherMapper;

    /**
     * 查询院校老师
     * 
     * @param teacherId 院校老师主键
     * @return 院校老师
     */
    @Override
    public SysUniversityTeacher selectSysUniversityTeacherByTeacherId(Long teacherId)
    {
        return sysUniversityTeacherMapper.selectSysUniversityTeacherByTeacherId(teacherId);
    }

    /**
     * 查询院校老师列表
     * 
     * @param sysUniversityTeacher 院校老师
     * @return 院校老师
     */
    @Override
    public List<SysUniversityTeacher> selectSysUniversityTeacherList(SysUniversityTeacher sysUniversityTeacher)
    {
        return sysUniversityTeacherMapper.selectSysUniversityTeacherList(sysUniversityTeacher);
    }

    /**
     * 新增院校老师
     * 
     * @param sysUniversityTeacher 院校老师
     * @return 结果
     */
    @Override
    public int insertSysUniversityTeacher(SysUniversityTeacher sysUniversityTeacher)
    {
        sysUniversityTeacher.setCreateTime(DateUtils.getNowDate());
        return sysUniversityTeacherMapper.insertSysUniversityTeacher(sysUniversityTeacher);
    }

    /**
     * 修改院校老师
     * 
     * @param sysUniversityTeacher 院校老师
     * @return 结果
     */
    @Override
    public int updateSysUniversityTeacher(SysUniversityTeacher sysUniversityTeacher)
    {
        sysUniversityTeacher.setUpdateTime(DateUtils.getNowDate());
        return sysUniversityTeacherMapper.updateSysUniversityTeacher(sysUniversityTeacher);
    }

    /**
     * 批量删除院校老师
     * 
     * @param teacherIds 需要删除的院校老师主键
     * @return 结果
     */
    @Override
    public int deleteSysUniversityTeacherByTeacherIds(Long[] teacherIds)
    {
        return sysUniversityTeacherMapper.deleteSysUniversityTeacherByTeacherIds(teacherIds);
    }

    /**
     * 删除院校老师信息
     * 
     * @param teacherId 院校老师主键
     * @return 结果
     */
    @Override
    public int deleteSysUniversityTeacherByTeacherId(Long teacherId)
    {
        return sysUniversityTeacherMapper.deleteSysUniversityTeacherByTeacherId(teacherId);
    }
}
