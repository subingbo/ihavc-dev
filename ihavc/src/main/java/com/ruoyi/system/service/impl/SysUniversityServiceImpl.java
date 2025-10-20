package com.ruoyi.system.service.impl;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.system.mapper.SysUniversityMapper;
import com.ruoyi.system.domain.SysUniversity;
import com.ruoyi.system.service.ISysUniversityService;

/**
 * 院校信息Service业务层处理
 * 
 * @author htwng
 * @date 2025-10-01
 */
@Service
public class SysUniversityServiceImpl implements ISysUniversityService 
{
    @Autowired
    private SysUniversityMapper sysUniversityMapper;

    /**
     * 查询院校信息
     * 
     * @param universityId 院校信息主键
     * @return 院校信息
     */
    @Override
    public SysUniversity selectSysUniversityByUniversityId(Long universityId)
    {
        return sysUniversityMapper.selectSysUniversityByUniversityId(universityId);
    }

    /**
     * 查询院校信息列表
     * 
     * @param sysUniversity 院校信息
     * @return 院校信息
     */
    @Override
    public List<SysUniversity> selectSysUniversityList(SysUniversity sysUniversity)
    {
        return sysUniversityMapper.selectSysUniversityList(sysUniversity);
    }

    /**
     * 新增院校信息
     * 
     * @param sysUniversity 院校信息
     * @return 结果
     */
    @Override
    public int insertSysUniversity(SysUniversity sysUniversity)
    {
        return sysUniversityMapper.insertSysUniversity(sysUniversity);
    }

    /**
     * 修改院校信息
     * 
     * @param sysUniversity 院校信息
     * @return 结果
     */
    @Override
    public int updateSysUniversity(SysUniversity sysUniversity)
    {
        return sysUniversityMapper.updateSysUniversity(sysUniversity);
    }

    /**
     * 批量删除院校信息
     * 
     * @param universityIds 需要删除的院校信息主键
     * @return 结果
     */
    @Override
    public int deleteSysUniversityByUniversityIds(Long[] universityIds)
    {
        return sysUniversityMapper.deleteSysUniversityByUniversityIds(universityIds);
    }

    /**
     * 删除院校信息信息
     * 
     * @param universityId 院校信息主键
     * @return 结果
     */
    @Override
    public int deleteSysUniversityByUniversityId(Long universityId)
    {
        return sysUniversityMapper.deleteSysUniversityByUniversityId(universityId);
    }

    /**
     * 批量新增院校信息
     * @param sysUniversityList
     * @return
     */
    @Override
    public int insertSysUniversityBatch(List<SysUniversity> sysUniversityList) {
        return sysUniversityMapper.insertSysUniversityBatch(sysUniversityList);
    }
}
