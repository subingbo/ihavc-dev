package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.SysOpenTeacher;

/**
 * 开放日老师关联表Service接口
 * 
 * @author ruoyi
 * @date 2026-02-03
 */
public interface ISysOpenTeacherService 
{
    /**
     * 查询开放日老师关联表
     * 
     * @param openId 开放日老师关联表主键
     * @return 开放日老师关联表
     */
    public SysOpenTeacher selectSysOpenTeacherByOpenId(Long openId);

    /**
     * 查询开放日老师关联表列表
     * 
     * @param sysOpenTeacher 开放日老师关联表
     * @return 开放日老师关联表集合
     */
    public List<SysOpenTeacher> selectSysOpenTeacherList(SysOpenTeacher sysOpenTeacher);

    /**
     * 新增开放日老师关联表
     * 
     * @param sysOpenTeacher 开放日老师关联表
     * @return 结果
     */
    public int insertSysOpenTeacher(SysOpenTeacher sysOpenTeacher);

    /**
     * 修改开放日老师关联表
     * 
     * @param sysOpenTeacher 开放日老师关联表
     * @return 结果
     */
    public int updateSysOpenTeacher(SysOpenTeacher sysOpenTeacher);

    /**
     * 批量删除开放日老师关联表
     * 
     * @param openIds 需要删除的开放日老师关联表主键集合
     * @return 结果
     */
    public int deleteSysOpenTeacherByOpenIds(Long[] openIds);

    /**
     * 删除开放日老师关联表信息
     * 
     * @param openId 开放日老师关联表主键
     * @return 结果
     */
    public int deleteSysOpenTeacherByOpenId(Long openId);

    /**
     * 批量新增开放日老师关联
     * 
     * @param openId 开放日ID
     * @param teacherIds 教师ID数组
     * @return 结果
     */
    public int batchInsertSysOpenTeacher(Long openId, Long[] teacherIds);
    
    /**
     * 删除特定开放日下的特定老师关联关系
     * 
     * @param openDayId 开放日ID
     * @param teacherId 教师ID
     * @return 删除的记录数
     */
    public int deleteSysOpenTeacherByOpenDayAndTeacherId(Long openDayId, Long teacherId);
}
