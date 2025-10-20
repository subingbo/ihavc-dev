package com.ruoyi.system.mapper;

import java.util.List;
import com.ruoyi.system.domain.SysUniversityCollege;
import com.ruoyi.system.domain.SysCollege;

/**
 * 关联院校与学院Mapper接口
 * 
 * @author subingbo
 * @date 2025-10-20
 */
public interface SysUniversityCollegeMapper 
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
     * 删除关联院校与学院
     * 
     * @param collegeId 关联院校与学院主键
     * @return 结果
     */
    public int deleteSysUniversityCollegeByCollegeId(Long collegeId);

    /**
     * 批量删除关联院校与学院
     * 
     * @param collegeIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteSysUniversityCollegeByCollegeIds(Long[] collegeIds);

    /**
     * 批量删除${subTable.functionName}
     * 
     * @param collegeIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteSysCollegeByCollegeIds(Long[] collegeIds);
    
    /**
     * 批量新增${subTable.functionName}
     * 
     * @param sysCollegeList ${subTable.functionName}列表
     * @return 结果
     */
    public int batchSysCollege(List<SysCollege> sysCollegeList);
    

    /**
     * 通过关联院校与学院主键删除${subTable.functionName}信息
     * 
     * @param collegeId 关联院校与学院ID
     * @return 结果
     */
    public int deleteSysCollegeByCollegeId(Long collegeId);
}
