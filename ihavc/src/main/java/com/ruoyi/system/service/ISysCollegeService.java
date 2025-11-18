package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.SysCollege;

/**
 * 学院信息Service接口
 * 
 * @author ruoyi
 * @date 2025-11-14
 */
public interface ISysCollegeService 
{
    /**
     * 查询学院信息
     * 
     * @param collegeId 学院信息主键
     * @return 学院信息
     */
    public SysCollege selectSysCollegeByCollegeId(Long collegeId);

    /**
     * 查询学院信息列表
     * 
     * @param sysCollege 学院信息
     * @return 学院信息集合
     */
    public List<SysCollege> selectSysCollegeList(SysCollege sysCollege);

    /**
     * 新增学院信息
     * 
     * @param sysCollege 学院信息
     * @return 结果
     */
    public int insertSysCollege(SysCollege sysCollege);

    /**
     * 修改学院信息
     * 
     * @param sysCollege 学院信息
     * @return 结果
     */
    public int updateSysCollege(SysCollege sysCollege);

    /**
     * 批量删除学院信息
     * 
     * @param collegeIds 需要删除的学院信息主键集合
     * @return 结果
     */
    public int deleteSysCollegeByCollegeIds(Long[] collegeIds);

    /**
     * 删除学院信息信息
     * 
     * @param collegeId 学院信息主键
     * @return 结果
     */
    public int deleteSysCollegeByCollegeId(Long collegeId);
}
