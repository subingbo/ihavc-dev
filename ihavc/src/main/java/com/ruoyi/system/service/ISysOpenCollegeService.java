package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.SysOpenCollege;
import com.ruoyi.system.domain.SysOpenDay;

/**
 * 院校开放日和学院关联表Service接口
 * 
 * @author ruoyi
 * @date 2025-12-02
 */
public interface ISysOpenCollegeService 
{
    /**
     * 查询院校开放日和学院关联表
     * 
     * @param openDayId 院校开放日和学院关联表主键
     * @return 院校开放日和学院关联表
     */
    public SysOpenCollege selectSysOpenCollegeByOpenDayId(Long openDayId);

    /**
     * 查询院校开放日和学院关联表列表
     * 
     * @param sysOpenCollege 院校开放日和学院关联表
     * @return 院校开放日和学院关联表集合
     */
    public List<SysOpenCollege> selectSysOpenCollegeList(SysOpenCollege sysOpenCollege);

    /**
     * 新增院校开放日和学院关联表
     * 
     * @param sysOpenCollege 院校开放日和学院关联表
     * @return 结果
     */
    public int insertSysOpenCollege(SysOpenCollege sysOpenCollege);

    /**
     * 修改院校开放日和学院关联表
     * 
     * @param sysOpenCollege 院校开放日和学院关联表
     * @return 结果
     */
    public int updateSysOpenCollege(SysOpenCollege sysOpenCollege);

    /**
     * 批量删除院校开放日和学院关联表
     * 
     * @param openDayIds 需要删除的院校开放日和学院关联表主键集合
     * @return 结果
     */
    public int deleteSysOpenCollegeByOpenDayIds(Long[] openDayIds);

    /**
     * 删除院校开放日和学院关联表信息
     * 
     * @param openDayId 院校开放日和学院关联表主键
     * @return 结果
     */
    public int deleteSysOpenCollegeByOpenDayId(Long openDayId);
    
    /**
     * 统计学院参加的开放日数量
     * 
     * @param collegeId 学院ID
     * @return 开放日数量
     */
    public int countOpenDaysByCollegeId(Long collegeId);
    
    /**
     * 查询学院参加的开放日详细信息
     * 
     * @param collegeId 学院ID
     * @return 开放日列表
     */
    public List<SysOpenDay> selectOpenDaysByCollegeId(Long collegeId);
    
    /**
     * 删除特定开放日下的特定学院关联关系
     * 
     * @param openDayId 开放日ID
     * @param collegeId 学院ID
     * @return 删除的记录数
     */
    public int deleteSysOpenCollegeByOpenDayAndCollegeId(Long openDayId, Long collegeId);
}
