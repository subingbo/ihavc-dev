package com.ruoyi.system.mapper;

import java.util.List;
import com.ruoyi.system.domain.SysUniversityTeacher;

/**
 * 院校老师Mapper接口
 * 
 * @author ruoyi
 * @date 2025-12-02
 */
public interface SysUniversityTeacherMapper 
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
     * 删除院校老师
     * 
     * @param teacherId 院校老师主键
     * @return 结果
     */
    public int deleteSysUniversityTeacherByTeacherId(Long teacherId);

    /**
     * 批量删除院校老师
     * 
     * @param teacherIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteSysUniversityTeacherByTeacherIds(Long[] teacherIds);

    /**
     * 根据学院ID查询教师列表
     * 
     * @param collegeId 学院ID
     * @return 教师列表
     */
    public List<SysUniversityTeacher> selectSysUniversityTeacherListByCollegeId(Long collegeId);
}
