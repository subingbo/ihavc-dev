package com.ruoyi.system.mapper;

import java.util.List;
import com.ruoyi.system.domain.SysLiveTeacher;
import com.ruoyi.system.domain.SysUniversityTeacher;

/**
 * 宣讲会直播间和院校老师的关联表Mapper接口
 * 
 * @author ruoyi
 * @date 2025-12-22
 */
public interface SysLiveTeacherMapper 
{
    /**
     * 查询宣讲会直播间和院校老师的关联表
     * 
     * @param liveId 宣讲会直播间和院校老师的关联表主键
     * @return 宣讲会直播间和院校老师的关联表
     */
    public SysLiveTeacher selectSysLiveTeacherByLiveId(Long liveId);

    /**
     * 查询宣讲会直播间和院校老师的关联表列表
     * 
     * @param sysLiveTeacher 宣讲会直播间和院校老师的关联表
     * @return 宣讲会直播间和院校老师的关联表集合
     */
    public List<SysLiveTeacher> selectSysLiveTeacherList(SysLiveTeacher sysLiveTeacher);

    /**
     * 新增宣讲会直播间和院校老师的关联表
     * 
     * @param sysLiveTeacher 宣讲会直播间和院校老师的关联表
     * @return 结果
     */
    public int insertSysLiveTeacher(SysLiveTeacher sysLiveTeacher);

    /**
     * 修改宣讲会直播间和院校老师的关联表
     * 
     * @param sysLiveTeacher 宣讲会直播间和院校老师的关联表
     * @return 结果
     */
    public int updateSysLiveTeacher(SysLiveTeacher sysLiveTeacher);

    /**
     * 删除宣讲会直播间和院校老师的关联表
     * 
     * @param liveId 宣讲会直播间和院校老师的关联表主键
     * @return 结果
     */
    public int deleteSysLiveTeacherByLiveId(Long liveId);

    /**
     * 批量删除宣讲会直播间和院校老师的关联表
     * 
     * @param liveIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteSysLiveTeacherByLiveIds(Long[] liveIds);

    /**
     * 批量删除院校老师
     * 
     * @param liveIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteSysUniversityTeacherByTeacherIds(Long[] liveIds);
    
    /**
     * 批量新增院校老师
     * 
     * @param sysUniversityTeacherList 院校老师列表
     * @return 结果
     */
    public int batchSysUniversityTeacher(List<SysUniversityTeacher> sysUniversityTeacherList);
    

    /**
     * 通过宣讲会直播间和院校老师的关联表主键删除院校老师信息
     * 
     * @param liveId 宣讲会直播间和院校老师的关联表ID
     * @return 结果
     */
    public int deleteSysUniversityTeacherByTeacherId(Long liveId);

    /**
     * 根据老师ID删除所有关联关系
     * 
     * @param teacherId 老师ID
     * @return 结果
     */
    public int deleteSysLiveTeacherByTeacherId(Long teacherId);
}
