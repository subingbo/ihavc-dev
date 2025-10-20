package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.SysUniversity;

/**
 * 院校信息Service接口
 * 
 * @author htwng
 * @date 2025-10-01
 */
public interface ISysUniversityService 
{
    /**
     * 查询院校信息
     * 
     * @param universityId 院校信息主键
     * @return 院校信息
     */
    public SysUniversity selectSysUniversityByUniversityId(Long universityId);

    /**
     * 查询院校信息列表
     * 
     * @param sysUniversity 院校信息
     * @return 院校信息集合
     */
    public List<SysUniversity> selectSysUniversityList(SysUniversity sysUniversity);

    /**
     * 新增院校信息
     * 
     * @param sysUniversity 院校信息
     * @return 结果
     */
    public int insertSysUniversity(SysUniversity sysUniversity);

    /**
     * 修改院校信息
     * 
     * @param sysUniversity 院校信息
     * @return 结果
     */
    public int updateSysUniversity(SysUniversity sysUniversity);

    /**
     * 批量删除院校信息
     * 
     * @param universityIds 需要删除的院校信息主键集合
     * @return 结果
     */
    public int deleteSysUniversityByUniversityIds(Long[] universityIds);

    /**
     * 删除院校信息信息
     * 
     * @param universityId 院校信息主键
     * @return 结果
     */
    public int deleteSysUniversityByUniversityId(Long universityId);

    /**
     * 批量新增院校信息
     * @param sysUniversityList
     * @return
     */
    public int insertSysUniversityBatch(List<SysUniversity> sysUniversityList);
}
