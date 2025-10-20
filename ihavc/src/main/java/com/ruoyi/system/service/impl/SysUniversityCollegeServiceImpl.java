package com.ruoyi.system.service.impl;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.ArrayList;
import com.ruoyi.common.utils.StringUtils;
import org.springframework.transaction.annotation.Transactional;
import com.ruoyi.system.domain.SysCollege;
import com.ruoyi.system.mapper.SysUniversityCollegeMapper;
import com.ruoyi.system.domain.SysUniversityCollege;
import com.ruoyi.system.service.ISysUniversityCollegeService;

/**
 * 关联院校与学院Service业务层处理
 * 
 * @author subingbo
 * @date 2025-10-20
 */
@Service
public class SysUniversityCollegeServiceImpl implements ISysUniversityCollegeService 
{
    @Autowired
    private SysUniversityCollegeMapper sysUniversityCollegeMapper;

    /**
     * 查询关联院校与学院
     * 
     * @param collegeId 关联院校与学院主键
     * @return 关联院校与学院
     */
    @Override
    public SysUniversityCollege selectSysUniversityCollegeByCollegeId(Long collegeId)
    {
        return sysUniversityCollegeMapper.selectSysUniversityCollegeByCollegeId(collegeId);
    }

    /**
     * 查询关联院校与学院列表
     * 
     * @param sysUniversityCollege 关联院校与学院
     * @return 关联院校与学院
     */
    @Override
    public List<SysUniversityCollege> selectSysUniversityCollegeList(SysUniversityCollege sysUniversityCollege)
    {
        return sysUniversityCollegeMapper.selectSysUniversityCollegeList(sysUniversityCollege);
    }

    /**
     * 新增关联院校与学院
     * 
     * @param sysUniversityCollege 关联院校与学院
     * @return 结果
     */
    @Transactional
    @Override
    public int insertSysUniversityCollege(SysUniversityCollege sysUniversityCollege)
    {
        int rows = sysUniversityCollegeMapper.insertSysUniversityCollege(sysUniversityCollege);
        insertSysCollege(sysUniversityCollege);
        return rows;
    }

    /**
     * 修改关联院校与学院
     * 
     * @param sysUniversityCollege 关联院校与学院
     * @return 结果
     */
    @Transactional
    @Override
    public int updateSysUniversityCollege(SysUniversityCollege sysUniversityCollege)
    {
        sysUniversityCollegeMapper.deleteSysCollegeByCollegeId(sysUniversityCollege.getCollegeId());
        insertSysCollege(sysUniversityCollege);
        return sysUniversityCollegeMapper.updateSysUniversityCollege(sysUniversityCollege);
    }

    /**
     * 批量删除关联院校与学院
     * 
     * @param collegeIds 需要删除的关联院校与学院主键
     * @return 结果
     */
    @Transactional
    @Override
    public int deleteSysUniversityCollegeByCollegeIds(Long[] collegeIds)
    {
        sysUniversityCollegeMapper.deleteSysCollegeByCollegeIds(collegeIds);
        return sysUniversityCollegeMapper.deleteSysUniversityCollegeByCollegeIds(collegeIds);
    }

    /**
     * 删除关联院校与学院信息
     * 
     * @param collegeId 关联院校与学院主键
     * @return 结果
     */
    @Transactional
    @Override
    public int deleteSysUniversityCollegeByCollegeId(Long collegeId)
    {
        sysUniversityCollegeMapper.deleteSysCollegeByCollegeId(collegeId);
        return sysUniversityCollegeMapper.deleteSysUniversityCollegeByCollegeId(collegeId);
    }

    /**
     * 新增${subTable.functionName}信息
     * 
     * @param sysUniversityCollege 关联院校与学院对象
     */
    public void insertSysCollege(SysUniversityCollege sysUniversityCollege)
    {
        List<SysCollege> sysCollegeList = sysUniversityCollege.getSysCollegeList();
        Long collegeId = sysUniversityCollege.getCollegeId();
        if (StringUtils.isNotNull(sysCollegeList))
        {
            List<SysCollege> list = new ArrayList<SysCollege>();
            for (SysCollege sysCollege : sysCollegeList)
            {
                sysCollege.setCollegeId(collegeId);
                list.add(sysCollege);
            }
            if (list.size() > 0)
            {
                sysUniversityCollegeMapper.batchSysCollege(list);
            }
        }
    }
}
