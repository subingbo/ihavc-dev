package com.ruoyi.system.service.impl;

import java.util.List;

import com.ruoyi.system.domain.SysOpenDay;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.ArrayList;
import com.ruoyi.common.utils.StringUtils;
import org.springframework.transaction.annotation.Transactional;
import com.ruoyi.system.domain.SysCollege;
import com.ruoyi.system.mapper.SysOpenCollegeMapper;
import com.ruoyi.system.domain.SysOpenCollege;
import com.ruoyi.system.service.ISysOpenCollegeService;

/**
 * 院校开放日和学院关联表Service业务层处理
 * 
 * @author ruoyi
 * @date 2025-12-02
 */
@Service
public class SysOpenCollegeServiceImpl implements ISysOpenCollegeService 
{
    @Autowired
    private SysOpenCollegeMapper sysOpenCollegeMapper;

    /**
     * 查询院校开放日和学院关联表
     * 
     * @param openDayId 院校开放日和学院关联表主键
     * @return 院校开放日和学院关联表
     */
    @Override
    public SysOpenCollege selectSysOpenCollegeByOpenDayId(Long openDayId)
    {
        return sysOpenCollegeMapper.selectSysOpenCollegeByOpenDayId(openDayId);
    }

    /**
     * 查询院校开放日和学院关联表列表
     * 
     * @param sysOpenCollege 院校开放日和学院关联表
     * @return 院校开放日和学院关联表
     */
    @Override
    public List<SysOpenCollege> selectSysOpenCollegeList(SysOpenCollege sysOpenCollege)
    {
        return sysOpenCollegeMapper.selectSysOpenCollegeList(sysOpenCollege);
    }

    /**
     * 新增院校开放日和学院关联表
     * 
     * @param sysOpenCollege 院校开放日和学院关联表
     * @return 结果
     */
    @Transactional
    @Override
    public int insertSysOpenCollege(SysOpenCollege sysOpenCollege)
    {
        int rows = sysOpenCollegeMapper.insertSysOpenCollege(sysOpenCollege);
        insertSysCollege(sysOpenCollege);
        return rows;
    }

    /**
     * 修改院校开放日和学院关联表
     * 
     * @param sysOpenCollege 院校开放日和学院关联表
     * @return 结果
     */
    @Transactional
    @Override
    public int updateSysOpenCollege(SysOpenCollege sysOpenCollege)
    {
        sysOpenCollegeMapper.deleteSysCollegeByCollegeId(sysOpenCollege.getOpenDayId());
        insertSysCollege(sysOpenCollege);
        return sysOpenCollegeMapper.updateSysOpenCollege(sysOpenCollege);
    }

    /**
     * 批量删除院校开放日和学院关联表
     * 
     * @param openDayIds 需要删除的院校开放日和学院关联表主键
     * @return 结果
     */
    @Transactional
    @Override
    public int deleteSysOpenCollegeByOpenDayIds(Long[] openDayIds)
    {
        return sysOpenCollegeMapper.deleteSysOpenCollegeByOpenDayIds(openDayIds);
    }

    /**
     * 删除院校开放日和学院关联表信息
     * 
     * @param openDayId 院校开放日和学院关联表主键
     * @return 结果
     */
    @Transactional
    @Override
    public int deleteSysOpenCollegeByOpenDayId(Long openDayId)
    {
        sysOpenCollegeMapper.deleteSysCollegeByCollegeId(openDayId);
        return sysOpenCollegeMapper.deleteSysOpenCollegeByOpenDayId(openDayId);
    }

    /**
     * 新增学院信息信息
     * 
     * @param sysOpenCollege 院校开放日和学院关联表对象
     */
    public void insertSysCollege(SysOpenCollege sysOpenCollege)
    {
        List<SysCollege> sysCollegeList = sysOpenCollege.getSysCollegeList();
        Long openDayId = sysOpenCollege.getOpenDayId();
        if (StringUtils.isNotNull(sysCollegeList))
        {
            List<SysCollege> list = new ArrayList<SysCollege>();
            for (SysCollege sysCollege : sysCollegeList)
            {
                // 此处不应该将openDayId设置为collegeId
                // sysCollege.setCollegeId(openDayId); // 注释掉错误的代码
                list.add(sysCollege);
            }
            if (list.size() > 0)
            {
                sysOpenCollegeMapper.batchSysCollege(list);
            }
        }
    }
    
    /**
     * 统计学院参加的开放日数量
     * 
     * @param collegeId 学院ID
     * @return 开放日数量
     */
    @Override
    public int countOpenDaysByCollegeId(Long collegeId)
    {
        return sysOpenCollegeMapper.countOpenDaysByCollegeId(collegeId);
    }
    
    /**
     * 查询学院参加的开放日详细信息
     * 
     * @param collegeId 学院ID
     * @return 开放日列表
     */
    @Override
    public List<SysOpenDay> selectOpenDaysByCollegeId(Long collegeId)
    {
        return sysOpenCollegeMapper.selectOpenDaysByCollegeId(collegeId);
    }
    
    /**
     * 删除特定开放日下的特定学院关联关系
     * 
     * @param openDayId 开放日ID
     * @param collegeId 学院ID
     * @return 删除的记录数
     */
    @Transactional
    @Override
    public int deleteSysOpenCollegeByOpenDayAndCollegeId(Long openDayId, Long collegeId)
    {
        return sysOpenCollegeMapper.deleteSysOpenCollegeByOpenDayAndCollegeId(openDayId, collegeId);
    }
}
