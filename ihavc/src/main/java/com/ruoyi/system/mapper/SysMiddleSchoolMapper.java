package com.ruoyi.system.mapper;

import java.util.List;
import com.ruoyi.system.domain.SysMiddleSchool;

/**
 * 中学信息Mapper接口
 * 
 * @author ruoyi
 * @date 2025-12-21
 */
public interface SysMiddleSchoolMapper 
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
     * 删除中学信息
     * 
     * @param id 中学信息主键
     * @return 结果
     */
    public int deleteSysMiddleSchoolById(Long id);

    /**
     * 批量删除中学信息
     * 
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteSysMiddleSchoolByIds(Long[] ids);

    /**
     * 根据名称查询中学信息（简单查询，不关联其他表）
     * 
     * @param name 中学名称
     * @return 中学信息
     */
    public SysMiddleSchool selectSysMiddleSchoolByName(String name);
}
