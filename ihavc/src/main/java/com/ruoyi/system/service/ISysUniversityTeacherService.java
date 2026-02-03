package com.ruoyi.system.service;

import java.util.List;
import java.util.Map;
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

    /**
     * 新增院校老师并关联直播间
     * 
     * @param params 包含老师信息和liveIds的Map
     * @return 老师信息
     */
    public SysUniversityTeacher insertTeacherWithLives(Map<String, Object> params);

    /**
     * 修改院校老师并更新直播间关联
     * 
     * @param params 包含teacherId、老师信息和liveIds的Map
     * @return 老师信息
     */
    public SysUniversityTeacher updateTeacherWithLives(Map<String, Object> params);

    /**
     * 删除院校老师及其关联
     * 
     * @param teacherIds 老师ID数组
     * @return 结果
     */
    public int deleteTeacherWithLives(Long[] teacherIds);

    /**
     * 根据学院ID查询教师列表
     * 
     * @param collegeId 学院ID
     * @return 教师列表
     */
    public List<SysUniversityTeacher> selectSysUniversityTeacherListByCollegeId(Long collegeId);
}
