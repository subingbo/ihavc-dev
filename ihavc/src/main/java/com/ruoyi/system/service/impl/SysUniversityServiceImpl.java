package com.ruoyi.system.service.impl;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.system.mapper.SysUniversityMapper;
import com.ruoyi.system.domain.SysUniversity;
import com.ruoyi.system.service.ISysUniversityService;

/**
 * 大学信息Service业务层处理
 * 
 * @author subingbo
 * @date 2025-10-24
 */
@Service
public class SysUniversityServiceImpl implements ISysUniversityService 
{
    @Autowired
    private SysUniversityMapper sysUniversityMapper;

    /**
     * 查询大学信息
     * 
     * @param id 大学信息主键
     * @return 大学信息
     */
    @Override
    public SysUniversity selectSysUniversityById(Long id)
    {
        return sysUniversityMapper.selectSysUniversityById(id);
    }

    /**
     * 查询大学信息列表
     * 
     * @param sysUniversity 大学信息
     * @return 大学信息
     */
    @Override
    public List<SysUniversity> selectSysUniversityList(SysUniversity sysUniversity)
    {
        return sysUniversityMapper.selectSysUniversityList(sysUniversity);
    }

    /**
     * 新增大学信息
     * 
     * @param sysUniversity 大学信息
     * @return 结果
     */
    @Override
    public int insertSysUniversity(SysUniversity sysUniversity)
    {
        return sysUniversityMapper.insertSysUniversity(sysUniversity);
    }

    /**
     * 修改大学信息
     * 
     * @param sysUniversity 大学信息
     * @return 结果
     */
    @Override
    public int updateSysUniversity(SysUniversity sysUniversity)
    {
        return sysUniversityMapper.updateSysUniversity(sysUniversity);
    }

    /**
     * 批量删除大学信息
     * 
     * @param ids 需要删除的大学信息主键
     * @return 结果
     */
    @Override
    public int deleteSysUniversityByIds(Long[] ids)
    {
        return sysUniversityMapper.deleteSysUniversityByIds(ids);
    }

    /**
     * 删除大学信息信息
     * 
     * @param id 大学信息主键
     * @return 结果
     */
    @Override
    public int deleteSysUniversityById(Long id)
    {
        return sysUniversityMapper.deleteSysUniversityById(id);
    }

    @Override
    public int insertSysUniversityBatch(List<SysUniversity> sysUniversityList) {
        return sysUniversityMapper.insertSysUniversityBatch(sysUniversityList);
    }
}
