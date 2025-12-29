package com.ruoyi.system.mapper;

import java.util.List;
import com.ruoyi.system.domain.SysUniversity;

/**
 * 大学信息Mapper接口
 * 
 * @author subingbo
 * @date 2025-10-24
 */
public interface SysUniversityMapper 
{
    /**
     * 查询大学信息
     * 
     * @param id 大学信息主键
     * @return 大学信息
     */
    public SysUniversity selectSysUniversityById(Long id);

    /**
     * 查询大学信息列表
     * 
     * @param sysUniversity 大学信息
     * @return 大学信息集合
     */
    public List<SysUniversity> selectSysUniversityList(SysUniversity sysUniversity);

    /**
     * 新增大学信息
     * 
     * @param sysUniversity 大学信息
     * @return 结果
     */
    public int insertSysUniversity(SysUniversity sysUniversity);

    /**
     * 修改大学信息
     * 
     * @param sysUniversity 大学信息
     * @return 结果
     */
    public int updateSysUniversity(SysUniversity sysUniversity);

    /**
     * 删除大学信息
     * 
     * @param id 大学信息主键
     * @return 结果
     */
    public int deleteSysUniversityById(Long id);

    /**
     * 批量删除大学信息
     * 
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteSysUniversityByIds(Long[] ids);

    /**
     * 批量新增院校信息
     * @param sysUniversityList
     * @return
     */
    public int insertSysUniversityBatch(List<SysUniversity> sysUniversityList);

    /**
     * 根据学校名称查询大学信息
     * @param name 学校名称
     * @return 大学信息
     */
    public SysUniversity selectSysUniversityByName(String name);
}
