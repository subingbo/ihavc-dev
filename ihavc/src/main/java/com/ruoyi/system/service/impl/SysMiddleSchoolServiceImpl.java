package com.ruoyi.system.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.system.mapper.SysMiddleSchoolMapper;
import com.ruoyi.system.domain.SysMiddleSchool;
import com.ruoyi.system.service.ISysMiddleSchoolService;

/**
 * 中学信息Service业务层处理
 * 
 * @author ruoyi
 * @date 2025-12-21
 */
@Service
public class SysMiddleSchoolServiceImpl implements ISysMiddleSchoolService 
{
    @Autowired
    private SysMiddleSchoolMapper sysMiddleSchoolMapper;

    /**
     * 查询中学信息
     * 
     * @param id 中学信息主键
     * @return 中学信息
     */
    @Override
    public SysMiddleSchool selectSysMiddleSchoolById(Long id)
    {
        return sysMiddleSchoolMapper.selectSysMiddleSchoolById(id);
    }

    /**
     * 查询中学信息列表
     * 
     * @param sysMiddleSchool 中学信息
     * @return 中学信息
     */
    @Override
    public List<SysMiddleSchool> selectSysMiddleSchoolList(SysMiddleSchool sysMiddleSchool)
    {
        return sysMiddleSchoolMapper.selectSysMiddleSchoolList(sysMiddleSchool);
    }

    /**
     * 新增中学信息
     * 
     * @param sysMiddleSchool 中学信息
     * @return 结果
     */
    @Override
    public int insertSysMiddleSchool(SysMiddleSchool sysMiddleSchool)
    {
        sysMiddleSchool.setCreateTime(DateUtils.getNowDate());
        return sysMiddleSchoolMapper.insertSysMiddleSchool(sysMiddleSchool);
    }

    /**
     * 修改中学信息
     * 
     * @param sysMiddleSchool 中学信息
     * @return 结果
     */
    @Override
    public int updateSysMiddleSchool(SysMiddleSchool sysMiddleSchool)
    {
        sysMiddleSchool.setUpdateTime(DateUtils.getNowDate());
        return sysMiddleSchoolMapper.updateSysMiddleSchool(sysMiddleSchool);
    }

    /**
     * 批量删除中学信息
     * 
     * @param ids 需要删除的中学信息主键
     * @return 结果
     */
    @Override
    public int deleteSysMiddleSchoolByIds(Long[] ids)
    {
        return sysMiddleSchoolMapper.deleteSysMiddleSchoolByIds(ids);
    }

    /**
     * 删除中学信息信息
     * 
     * @param id 中学信息主键
     * @return 结果
     */
    @Override
    public int deleteSysMiddleSchoolById(Long id)
    {
        return sysMiddleSchoolMapper.deleteSysMiddleSchoolById(id);
    }
}
