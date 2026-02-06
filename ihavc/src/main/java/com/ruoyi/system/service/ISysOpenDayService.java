package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.SysOpenDay;
import com.ruoyi.system.domain.vo.SysOpenDayWithCollegesVo;
import com.ruoyi.system.domain.vo.SysOpenDayWithUniversityVo;

/**
 * 院校开放日Service接口
 * 
 * @author ruoyi
 * @date 2025-12-02
 */
public interface ISysOpenDayService 
{
    /**
     * 查询院校开放日
     * 
     * @param id 院校开放日主键
     * @return 院校开放日
     */
    public SysOpenDay selectSysOpenDayById(Long id);

    /**
     * 查询院校开放日列表
     * 
     * @param sysOpenDay 院校开放日
     * @return 院校开放日集合
     */
    public List<SysOpenDay> selectSysOpenDayList(SysOpenDay sysOpenDay);

    /**
     * 新增院校开放日
     * 
     * @param sysOpenDay 院校开放日
     * @return 结果
     */
    public int insertSysOpenDay(SysOpenDay sysOpenDay);

    /**
     * 修改院校开放日
     * 
     * @param sysOpenDay 院校开放日
     * @return 结果
     */
    public int updateSysOpenDay(SysOpenDay sysOpenDay);

    /**
     * 批量删除院校开放日
     * 
     * @param ids 需要删除的院校开放日主键集合
     * @return 结果
     */
    public int deleteSysOpenDayByIds(Long[] ids);

    /**
     * 删除院校开放日信息
     * 
     * @param id 院校开放日主键
     * @return 结果
     */
    public int deleteSysOpenDayById(Long id);
    
    /**
     * 根据开放日ID查询开放日及关联学院信息
     * 
     * @param id 开放日ID
     * @return 开放日及学院信息
     */
    public SysOpenDayWithCollegesVo selectOpenDayWithCollegesById(Long id);
    
    /**
     * 根据开放日ID查询开放日、关联学院及大学信息
     * 
     * @param id 开放日ID
     * @return 开放日、学院及大学信息
     */
    public SysOpenDayWithUniversityVo selectOpenDayWithUniversityById(Long id);
}
