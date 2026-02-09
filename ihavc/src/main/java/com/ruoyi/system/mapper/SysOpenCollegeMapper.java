package com.ruoyi.system.mapper;

import java.util.List;
import com.ruoyi.system.domain.SysOpenCollege;
import com.ruoyi.system.domain.SysCollege;
import com.ruoyi.system.domain.SysOpenDay;
import org.apache.ibatis.annotations.Param;

/**
 * 院校开放日和学院关联表Mapper接口
 * 
 * @author ruoyi
 * @date 2025-12-02
 */
public interface SysOpenCollegeMapper 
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
     * 删除院校开放日和学院关联表
     * 
     * @param openDayId 院校开放日和学院关联表主键
     * @return 结果
     */
    public int deleteSysOpenCollegeByOpenDayId(Long openDayId);

    /**
     * 批量删除院校开放日和学院关联表
     * 
     * @param openDayIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteSysOpenCollegeByOpenDayIds(Long[] openDayIds);

    /**
     * 批量删除学院信息
     * 
     * @param openDayIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteSysCollegeByCollegeIds(Long[] openDayIds);
    
    /**
     * 批量新增学院信息
     * 
     * @param sysCollegeList 学院信息列表
     * @return 结果
     */
    public int batchSysCollege(List<SysCollege> sysCollegeList);
    

    /**
     * 通过院校开放日和学院关联表主键删除学院信息信息
     * 
     * @param openDayId 院校开放日和学院关联表ID
     * @return 结果
     */
    public int deleteSysCollegeByCollegeId(Long openDayId);
    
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
    public int deleteSysOpenCollegeByOpenDayAndCollegeId(@Param("openDayId") Long openDayId, @Param("collegeId") Long collegeId);
}
