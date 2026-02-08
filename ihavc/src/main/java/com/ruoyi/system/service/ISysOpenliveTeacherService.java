package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.SysOpenliveTeacher;

/**
 * 开放日直播间和老师的关联表Service接口
 * 
 * @author ruoyi
 * @date 2026-02-08
 */
public interface ISysOpenliveTeacherService 
{
    /**
     * 查询开放日直播间和老师的关联表
     * 
     * @param openLiveId 开放日直播间和老师的关联表主键
     * @return 开放日直播间和老师的关联表
     */
    public SysOpenliveTeacher selectSysOpenliveTeacherByOpenLiveId(Long openLiveId);

    /**
     * 查询开放日直播间和老师的关联表列表
     * 
     * @param sysOpenliveTeacher 开放日直播间和老师的关联表
     * @return 开放日直播间和老师的关联表集合
     */
    public List<SysOpenliveTeacher> selectSysOpenliveTeacherList(SysOpenliveTeacher sysOpenliveTeacher);

    /**
     * 新增开放日直播间和老师的关联表
     * 
     * @param sysOpenliveTeacher 开放日直播间和老师的关联表
     * @return 结果
     */
    public int insertSysOpenliveTeacher(SysOpenliveTeacher sysOpenliveTeacher);

    /**
     * 修改开放日直播间和老师的关联表
     * 
     * @param sysOpenliveTeacher 开放日直播间和老师的关联表
     * @return 结果
     */
    public int updateSysOpenliveTeacher(SysOpenliveTeacher sysOpenliveTeacher);

    /**
     * 批量删除开放日直播间和老师的关联表
     * 
     * @param openLiveIds 需要删除的开放日直播间和老师的关联表主键集合
     * @return 结果
     */
    public int deleteSysOpenliveTeacherByOpenLiveIds(Long[] openLiveIds);

    /**
     * 删除开放日直播间和老师的关联表信息
     * 
     * @param openLiveId 开放日直播间和老师的关联表主键
     * @return 结果
     */
    public int deleteSysOpenliveTeacherByOpenLiveId(Long openLiveId);
}
