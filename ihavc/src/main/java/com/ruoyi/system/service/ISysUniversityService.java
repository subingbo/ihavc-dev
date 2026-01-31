package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.SysUniversity;
import com.ruoyi.system.domain.vo.SysUniversityVo;

/**
 * 大学信息Service接口
 * 
 * @author subingbo
 * @date 2025-10-24
 */
public interface ISysUniversityService 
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

    /*
    * 新增信息
    * */
    public int insertSysUniversity(SysUniversity sysUniversity);

    /**
     * 新增大学信息
     * 
     * @param sysUniversity 大学信息
     * @return 结果
     */
    public int insertSysUniversity(SysUniversityVo sysUniversity);

    /**
     * 修改大学信息
     * 
     * @param sysUniversity 大学信息
     * @return 结果
     */
    public int updateSysUniversity(SysUniversity sysUniversity);

    /**
     * 批量删除大学信息
     * 
     * @param ids 需要删除的大学信息主键集合
     * @return 结果
     */
    public int deleteSysUniversityByIds(Long[] ids);

    /**
     * 删除大学信息信息
     * 
     * @param id 大学信息主键
     * @return 结果
     */
    public int deleteSysUniversityById(Long id);

    public int insertSysUniversityBatch(List<SysUniversity> sysUniversityList);

}
