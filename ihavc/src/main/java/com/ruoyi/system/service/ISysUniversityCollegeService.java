package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.SysUniversityCollege;

/**
 * 关联院校与学院Service接口
 * 
 * @author subingbo
 * @date 2025-10-20
 */
public interface ISysUniversityCollegeService 
{
    /**
     * 查询关联院校与学院
     * 
     * @param collegeId 关联院校与学院主键
     * @return 关联院校与学院
     */
    public SysUniversityCollege selectSysUniversityCollegeByCollegeId(Long collegeId);

    /**
     * 查询关联院校与学院列表
     * 
     * @param sysUniversityCollege 关联院校与学院
     * @return 关联院校与学院集合
     */
    public List<SysUniversityCollege> selectSysUniversityCollegeList(SysUniversityCollege sysUniversityCollege);

    /**
     * 新增关联院校与学院
     * 
     * @param sysUniversityCollege 关联院校与学院
     * @return 结果
     */
    public int insertSysUniversityCollege(SysUniversityCollege sysUniversityCollege);

    /**
     * 修改关联院校与学院
     * 
     * @param sysUniversityCollege 关联院校与学院
     * @return 结果
     */
    public int updateSysUniversityCollege(SysUniversityCollege sysUniversityCollege);

    /**
     * 批量删除关联院校与学院
     * 
     * @param collegeIds 需要删除的关联院校与学院主键集合
     * @return 结果
     */
    public int deleteSysUniversityCollegeByCollegeIds(Long[] collegeIds);

    /**
     * 删除关联院校与学院信息
     * 
     * @param collegeId 关联院校与学院主键
     * @return 结果
     */
    public int deleteSysUniversityCollegeByCollegeId(Long collegeId);
}
