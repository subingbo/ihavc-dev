package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.SysUniversityTeacher;

/**
 * 院校老师Service接口
 * 
 * @author ruoyi
 * @date 2025-12-02
 */
public interface ISysUniversityTeacherService 
{
    /**
     * 查询院校老师
     * 
     * @param teacherId 院校老师主键
     * @return 院校老师
     */
    public SysUniversityTeacher selectSysUniversityTeacherByTeacherId(Long teacherId);

    /**
     * 查询院校老师列表
     * 
     * @param sysUniversityTeacher 院校老师
     * @return 院校老师集合
     */
    public List<SysUniversityTeacher> selectSysUniversityTeacherList(SysUniversityTeacher sysUniversityTeacher);

    /**
     * 新增院校老师
     * 
     * @param sysUniversityTeacher 院校老师
     * @return 结果
     */
    public int insertSysUniversityTeacher(SysUniversityTeacher sysUniversityTeacher);

    /**
     * 修改院校老师
     * 
     * @param sysUniversityTeacher 院校老师
     * @return 结果
     */
    public int updateSysUniversityTeacher(SysUniversityTeacher sysUniversityTeacher);

    /**
     * 批量删除院校老师
     * 
     * @param teacherIds 需要删除的院校老师主键集合
     * @return 结果
     */
    public int deleteSysUniversityTeacherByTeacherIds(Long[] teacherIds);

    /**
     * 删除院校老师信息
     * 
     * @param teacherId 院校老师主键
     * @return 结果
     */
    public int deleteSysUniversityTeacherByTeacherId(Long teacherId);
}
