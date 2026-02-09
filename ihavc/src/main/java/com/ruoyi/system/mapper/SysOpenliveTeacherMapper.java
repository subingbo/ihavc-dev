package com.ruoyi.system.mapper;

import java.util.List;
import com.ruoyi.system.domain.SysOpenliveTeacher;
import com.ruoyi.system.domain.vo.SysOpenLiveTeacherDetailVo;
import org.apache.ibatis.annotations.Param;

/**
 * 开放日直播间和老师的关联表Mapper接口
 * 
 * @author ruoyi
 * @date 2026-02-08
 */
public interface SysOpenliveTeacherMapper 
{
    /**
     * 查询开放日直播间和老师的关联表
     * 
     * @param openLiveId 开放日直播间和老师的关联表主键
     * @return 开放日直播间和老师的关联表
     */
    public SysOpenliveTeacher selectSysOpenliveTeacherByOpenLiveId(Long openLiveId);

    /**
     * 查询开放日直播间和老师的关联表列表
     * 
     * @param sysOpenliveTeacher 开放日直播间和老师的关联表
     * @return 开放日直播间和老师的关联表集合
     */
    public List<SysOpenliveTeacher> selectSysOpenliveTeacherList(SysOpenliveTeacher sysOpenliveTeacher);

    /**
     * 新增开放日直播间和老师的关联表
     * 
     * @param sysOpenliveTeacher 开放日直播间和老师的关联表
     * @return 结果
     */
    public int insertSysOpenliveTeacher(SysOpenliveTeacher sysOpenliveTeacher);

    /**
     * 修改开放日直播间和老师的关联表
     * 
     * @param sysOpenliveTeacher 开放日直播间和老师的关联表
     * @return 结果
     */
    public int updateSysOpenliveTeacher(SysOpenliveTeacher sysOpenliveTeacher);

    /**
     * 删除开放日直播间和老师的关联表
     * 
     * @param openLiveId 开放日直播间和老师的关联表主键
     * @return 结果
     */
    public int deleteSysOpenliveTeacherByOpenLiveId(Long openLiveId);

    /**
     * 批量删除开放日直播间和老师的关联表
     * 
     * @param openLiveIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteSysOpenliveTeacherByOpenLiveIds(Long[] openLiveIds);
    
    /**
     * 根据直播间ID查询关联的老师列表
     * 
     * @param openLiveId 直播间ID
     * @return 老师列表
     */
    public List<SysOpenliveTeacher> selectTeachersByLiveRoomId(Long openLiveId);
    
    /**
     * 根据直播间ID查询关联的老师详细信息列表
     * 
     * @param openLiveId 直播间ID
     * @return 老师详细信息列表
     */
    public List<SysOpenLiveTeacherDetailVo> selectTeacherDetailsByLiveRoomId(Long openLiveId);
    
    /**
     * 为直播间分配老师
     * 
     * @param sysOpenliveTeacher 老师关联信息
     * @return 结果
     */
    public int assignTeacher(SysOpenliveTeacher sysOpenliveTeacher);
    
    /**
     * 移除直播间关联的老师
     * 
     * @param openLiveId 开放日直播ID
     * @param teacherId 老师ID
     * @return 结果
     */
    public int removeTeacher(@Param("openLiveId") Integer openLiveId, @Param("teacherId") Integer teacherId);
}
