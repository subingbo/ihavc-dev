package com.ruoyi.system.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.system.mapper.SysCollegeMapper;
import com.ruoyi.system.domain.SysCollege;
import com.ruoyi.system.service.ISysCollegeService;

/**
 * 学院信息Service业务层处理
 * 
 * @author ruoyi
 * @date 2025-11-14
 */
@Service
public class SysCollegeServiceImpl implements ISysCollegeService 
{
    @Autowired
    private SysCollegeMapper sysCollegeMapper;

    /**
     * 查询学院信息
     * 
     * @param collegeId 学院信息主键
     * @return 学院信息
     */
    @Override
    public SysCollege selectSysCollegeByCollegeId(Long collegeId)
    {
        return sysCollegeMapper.selectSysCollegeByCollegeId(collegeId);
    }

    /**
     * 查询学院信息列表
     * 
     * @param sysCollege 学院信息
     * @return 学院信息
     */
    @Override
    public List<SysCollege> selectSysCollegeList(SysCollege sysCollege)
    {
        return sysCollegeMapper.selectSysCollegeList(sysCollege);
    }

    /**
     * 新增学院信息
     * 
     * @param sysCollege 学院信息
     * @return 结果
     */
    @Override
    public int insertSysCollege(SysCollege sysCollege)
    {
        sysCollege.setCreateTime(DateUtils.getNowDate());
        return sysCollegeMapper.insertSysCollege(sysCollege);
    }

    /**
     * 修改学院信息
     * 
     * @param sysCollege 学院信息
     * @return 结果
     */
    @Override
    public int updateSysCollege(SysCollege sysCollege)
    {
        sysCollege.setUpdateTime(DateUtils.getNowDate());
        return sysCollegeMapper.updateSysCollege(sysCollege);
    }

    /**
     * 批量删除学院信息
     * 
     * @param collegeIds 需要删除的学院信息主键
     * @return 结果
     */
    @Override
    public int deleteSysCollegeByCollegeIds(Long[] collegeIds)
    {
        return sysCollegeMapper.deleteSysCollegeByCollegeIds(collegeIds);
    }

    /**
     * 删除学院信息信息
     * 
     * @param collegeId 学院信息主键
     * @return 结果
     */
    @Override
    public int deleteSysCollegeByCollegeId(Long collegeId)
    {
        return sysCollegeMapper.deleteSysCollegeByCollegeId(collegeId);
    }
}
