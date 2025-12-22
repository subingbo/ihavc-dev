package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.SysLiveTeacher;

/**
 * 宣讲会直播间和院校老师的关联表Service接口
 * 
 * @author ruoyi
 * @date 2025-12-22
 */
public interface ISysLiveTeacherService 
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
     * 批量删除宣讲会直播间和院校老师的关联表
     * 
     * @param liveIds 需要删除的宣讲会直播间和院校老师的关联表主键集合
     * @return 结果
     */
    public int deleteSysLiveTeacherByLiveIds(Long[] liveIds);

    /**
     * 删除宣讲会直播间和院校老师的关联表信息
     * 
     * @param liveId 宣讲会直播间和院校老师的关联表主键
     * @return 结果
     */
    public int deleteSysLiveTeacherByLiveId(Long liveId);
}
