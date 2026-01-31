package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.SysMiddleSchool;
import com.ruoyi.system.domain.SysMidshcoolLecture;
import com.ruoyi.system.domain.vo.SysMiddleSchoolWithLecturesVo;

/**
 * 中学信息Service接口
 * 
 * @author ruoyi
 * @date 2025-12-21
 */
public interface ISysMiddleSchoolService 
{
    /**
     * 查询中学信息
     * 
     * @param id 中学信息主键
     * @return 中学信息
     */
    public SysMiddleSchool selectSysMiddleSchoolById(Long id);

    /**
     * 查询中学信息列表
     * 
     * @param sysMiddleSchool 中学信息
     * @return 中学信息集合
     */
    public List<SysMiddleSchool> selectSysMiddleSchoolList(SysMiddleSchool sysMiddleSchool);

    /**
     * 新增中学信息
     * 
     * @param sysMiddleSchool 中学信息
     * @return 结果
     */
    public int insertSysMiddleSchool(SysMiddleSchool sysMiddleSchool);

    /**
     * 修改中学信息
     * 
     * @param sysMiddleSchool 中学信息
     * @return 结果
     */
    public int updateSysMiddleSchool(SysMiddleSchool sysMiddleSchool);

    /**
     * 批量删除中学信息
     * 
     * @param ids 需要删除的中学信息主键集合
     * @return 结果
     */
    public int deleteSysMiddleSchoolByIds(Long[] ids);

    /**
     * 删除中学信息信息
     * 
     * @param id 中学信息主键
     * @return 结果
     */
    public int deleteSysMiddleSchoolById(Long id);

    /**
     * 查询中学信息及其宣讲会列表
     * 
     * @param id 中学信息主键
     * @return 中学信息及其宣讲会列表
     */
    public SysMiddleSchoolWithLecturesVo selectSysMiddleSchoolWithLecturesById(Long id);

    /**
     * 根据名称查询中学信息
     * 
     * @param name 中学名称
     * @return 中学信息
     */
    public SysMiddleSchool selectSysMiddleSchoolByName(String name);
}
