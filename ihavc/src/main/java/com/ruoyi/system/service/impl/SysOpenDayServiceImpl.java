package com.ruoyi.system.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import com.ruoyi.system.domain.vo.SysOpenDayWithCollegesVo;
import com.ruoyi.system.domain.vo.SysOpenDayWithUniversityVo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.system.mapper.SysOpenDayMapper;
import com.ruoyi.system.mapper.SysUniversityMapper;
import com.ruoyi.system.domain.SysOpenDay;
import com.ruoyi.system.domain.SysUniversity;
import com.ruoyi.system.service.ISysOpenDayService;

/**
 * 院校开放日Service业务层处理
 * 
 * @author ruoyi
 * @date 2025-12-02
 */
@Service
public class SysOpenDayServiceImpl implements ISysOpenDayService 
{
    @Autowired
    private SysOpenDayMapper sysOpenDayMapper;
    
    @Autowired
    private SysUniversityMapper sysUniversityMapper;

    /**
     * 查询院校开放日
     * 
     * @param id 院校开放日主键
     * @return 院校开放日
     */
    @Override
    public SysOpenDay selectSysOpenDayById(Long id)
    {
        return sysOpenDayMapper.selectSysOpenDayById(id);
    }

    /**
     * 查询院校开放日列表
     * 
     * @param sysOpenDay 院校开放日
     * @return 院校开放日
     */
    @Override
    public List<SysOpenDay> selectSysOpenDayList(SysOpenDay sysOpenDay)
    {
        return sysOpenDayMapper.selectSysOpenDayList(sysOpenDay);
    }

    /**
     * 新增院校开放日
     * 
     * @param sysOpenDay 院校开放日
     * @return 结果
     */
    @Override
    public int insertSysOpenDay(SysOpenDay sysOpenDay)
    {
        sysOpenDay.setCreateTime(DateUtils.getNowDate());
        return sysOpenDayMapper.insertSysOpenDay(sysOpenDay);
    }

    /**
     * 修改院校开放日
     * 
     * @param sysOpenDay 院校开放日
     * @return 结果
     */
    @Override
    public int updateSysOpenDay(SysOpenDay sysOpenDay)
    {
        sysOpenDay.setUpdateTime(DateUtils.getNowDate());
        return sysOpenDayMapper.updateSysOpenDay(sysOpenDay);
    }

    /**
     * 批量删除院校开放日
     * 
     * @param ids 需要删除的院校开放日主键
     * @return 结果
     */
    @Override
    public int deleteSysOpenDayByIds(Long[] ids)
    {
        return sysOpenDayMapper.deleteSysOpenDayByIds(ids);
    }

    /**
     * 删除院校开放日信息
     * 
     * @param id 院校开放日主键
     * @return 结果
     */
    @Override
    public int deleteSysOpenDayById(Long id)
    {
        return sysOpenDayMapper.deleteSysOpenDayById(id);
    }
    
    /**
     * 根据开放日ID查询开放日及关联学院信息
     * 
     * @param id 开放日ID
     * @return 开放日及学院信息
     */
    @Override
    public SysOpenDayWithCollegesVo selectOpenDayWithCollegesById(Long id)
    {
        return sysOpenDayMapper.selectOpenDayWithCollegesById(id);
    }
    
    /**
     * 根据开放日ID查询开放日、关联学院及大学信息
     * 
     * @param id 开放日ID
     * @return 开放日、学院及大学信息
     */
    @Override
    public SysOpenDayWithUniversityVo selectOpenDayWithUniversityById(Long id)
    {
        // 先查询开放日及学院信息
        SysOpenDayWithCollegesVo openDayWithColleges = sysOpenDayMapper.selectOpenDayWithCollegesById(id);
        if (openDayWithColleges == null) {
            return null;
        }
        
        // 查询对应的大学信息
        com.ruoyi.system.domain.SysUniversity universityInfo = null;
        if (openDayWithColleges.getUniversityId() != null) {
            universityInfo = sysUniversityMapper.selectSysUniversityById(openDayWithColleges.getUniversityId());
        }
        
        // 封装结果
        return new SysOpenDayWithUniversityVo(openDayWithColleges, universityInfo);
    }
}
