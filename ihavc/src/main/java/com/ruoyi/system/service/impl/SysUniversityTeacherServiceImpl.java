package com.ruoyi.system.service.impl;

import java.util.List;
import java.util.Map;
import com.ruoyi.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import com.ruoyi.system.mapper.SysUniversityTeacherMapper;
import com.ruoyi.system.mapper.SysLiveTeacherMapper;
import com.ruoyi.system.domain.SysUniversityTeacher;
import com.ruoyi.system.domain.SysLiveTeacher;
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

    @Autowired
    private SysLiveTeacherMapper sysLiveTeacherMapper;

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

    /**
     * 根据学院ID查询教师列表
     * 
     * @param collegeId 学院ID
     * @return 教师列表
     */
    @Override
    public List<SysUniversityTeacher> selectSysUniversityTeacherListByCollegeId(Long collegeId)
    {
        return sysUniversityTeacherMapper.selectSysUniversityTeacherListByCollegeId(collegeId);
    }

    /**
     * 新增院校老师并关联直播间
     */
    @Override
    @Transactional
    public SysUniversityTeacher insertTeacherWithLives(Map<String, Object> params)
    {
        // 构建老师对象
        SysUniversityTeacher teacher = new SysUniversityTeacher();
        teacher.setCollegeId(params.get("collegeId") != null ? Long.valueOf(params.get("collegeId").toString()) : null);
        teacher.setUniversityId(params.get("universityId") != null ? Long.valueOf(params.get("universityId").toString()) : null);
        teacher.setTeacherName((String) params.get("teacherName"));
        teacher.setTeacherPosition((String) params.get("teacherPosition"));
        teacher.setTeacherField((String) params.get("teacherField"));
        teacher.setStatus((String) params.get("status"));
        teacher.setCreateTime(DateUtils.getNowDate());

        // 插入老师
        sysUniversityTeacherMapper.insertSysUniversityTeacher(teacher);

        // 如果有liveIds，建立关联
        @SuppressWarnings("unchecked")
        List<Integer> liveIds = (List<Integer>) params.get("liveIds");
        if (liveIds != null && !liveIds.isEmpty())
        {
            for (Integer liveId : liveIds)
            {
                SysLiveTeacher liveTeacher = new SysLiveTeacher();
                liveTeacher.setLiveId(Long.valueOf(liveId));
                liveTeacher.setTeacherId(teacher.getTeacherId());
                liveTeacher.setCreateTime(DateUtils.getNowDate());
                sysLiveTeacherMapper.insertSysLiveTeacher(liveTeacher);
            }
        }

        return teacher;
    }

    /**
     * 修改院校老师并更新直播间关联
     */
    @Override
    @Transactional
    public SysUniversityTeacher updateTeacherWithLives(Map<String, Object> params)
    {
        Long teacherId = Long.valueOf(params.get("teacherId").toString());
        
        // 更新老师信息
        SysUniversityTeacher teacher = new SysUniversityTeacher();
        teacher.setTeacherId(teacherId);
        teacher.setCollegeId(params.get("collegeId") != null ? Long.valueOf(params.get("collegeId").toString()) : null);
        teacher.setUniversityId(params.get("universityId") != null ? Long.valueOf(params.get("universityId").toString()) : null);
        teacher.setTeacherName((String) params.get("teacherName"));
        teacher.setTeacherPosition((String) params.get("teacherPosition"));
        teacher.setTeacherField((String) params.get("teacherField"));
        teacher.setStatus((String) params.get("status"));
        teacher.setUpdateTime(DateUtils.getNowDate());
        
        sysUniversityTeacherMapper.updateSysUniversityTeacher(teacher);

        // 删除老的关联
        sysLiveTeacherMapper.deleteSysLiveTeacherByTeacherId(teacherId);

        // 如果有liveIds，重新建立关联
        @SuppressWarnings("unchecked")
        List<Integer> liveIds = (List<Integer>) params.get("liveIds");
        if (liveIds != null && !liveIds.isEmpty())
        {
            for (Integer liveId : liveIds)
            {
                SysLiveTeacher liveTeacher = new SysLiveTeacher();
                liveTeacher.setLiveId(Long.valueOf(liveId));
                liveTeacher.setTeacherId(teacherId);
                liveTeacher.setCreateTime(DateUtils.getNowDate());
                sysLiveTeacherMapper.insertSysLiveTeacher(liveTeacher);
            }
        }

        return sysUniversityTeacherMapper.selectSysUniversityTeacherByTeacherId(teacherId);
    }

    /**
     * 删除院校老师及其与高校在线宣讲会的关联
     */
    @Override
    @Transactional
    public int deleteTeacherWithLives(Long[] teacherIds)
    {
        // 先删除关联
        for (Long teacherId : teacherIds)
        {
            sysLiveTeacherMapper.deleteSysLiveTeacherByTeacherId(teacherId);
        }
        
        // 再删除老师
        return sysUniversityTeacherMapper.deleteSysUniversityTeacherByTeacherIds(teacherIds);
    }
}
