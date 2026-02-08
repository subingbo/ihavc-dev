package com.ruoyi.system.mapper;

import java.util.List;
import com.ruoyi.system.domain.SysOpenTeacher;
import org.apache.ibatis.annotations.Param;

/**
 * 开放日老师关联表Mapper接口
 * 
 * @author ruoyi
 * @date 2026-02-03
 */
public interface SysOpenTeacherMapper 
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
     * 删除开放日老师关联表
     * 
     * @param openId 开放日老师关联表主键
     * @return 结果
     */
    public int deleteSysOpenTeacherByOpenId(Long openId);

    /**
     * 批量删除开放日老师关联表
     * 
     * @param openIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteSysOpenTeacherByOpenIds(Long[] openIds);

    /**
     * 根据开放日ID和教师ID查询开放日老师关联
     * 
     * @param openId 开放日ID
     * @param teacherId 教师ID
     * @return 开放日老师关联
     */
    public SysOpenTeacher selectSysOpenTeacherByOpenIdAndTeacherId(Long openId, Long teacherId);
    
    /**
     * 删除特定开放日下的特定老师关联关系
     * 
     * @param openDayId 开放日ID
     * @param teacherId 教师ID
     * @return 删除的记录数
     */
    public int deleteSysOpenTeacherByOpenDayAndTeacherId(@Param("openDayId") Long openDayId, @Param("teacherId") Long teacherId);
}
