package com.ruoyi.system.mapper;

import java.util.List;
import com.ruoyi.system.domain.SysLectureLives;
import com.ruoyi.system.domain.vo.SysLectureLiveVo;
import com.ruoyi.system.domain.vo.UniversitySimpleVo;
import com.ruoyi.system.domain.vo.LiveReviewVo;

/**
 * 查询中学宣讲会的直播间Mapper接口
 * 
 * @author ruoyi
 * @date 2025-12-17
 */
public interface SysLectureLivesMapper 
{
    /**
     * 查询查询中学宣讲会的直播间
     * 
     * @param id 查询中学宣讲会的直播间主键
     * @return 查询中学宣讲会的直播间
     */
    public SysLectureLiveVo selectSysLectureLivesById(Long id);

    /**
     * 查询查询中学宣讲会的直播间列表
     * 
     * @param sysLectureLives 查询中学宣讲会的直播间
     * @return 查询中学宣讲会的直播间集合
     */
    public List<SysLectureLives> selectSysLectureLivesList(SysLectureLives sysLectureLives);

    /**
     * 新增查询中学宣讲会的直播间
     * 
     * @param sysLectureLives 查询中学宣讲会的直播间
     * @return 结果
     */
    public int insertSysLectureLives(SysLectureLives sysLectureLives);

    /**
     * 修改查询中学宣讲会的直播间
     * 
     * @param sysLectureLives 查询中学宣讲会的直播间
     * @return 结果
     */
    public int updateSysLectureLives(SysLectureLives sysLectureLives);

    /**
     * 删除查询中学宣讲会的直播间
     * 
     * @param id 查询中学宣讲会的直播间主键
     * @return 结果
     */
    public int deleteSysLectureLivesById(Long id);

    /**
     * 批量删除查询中学宣讲会的直播间
     * 
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteSysLectureLivesByIds(Long[] ids);

    /**
     * 根据所属中学id查询中学宣讲会底下院校直播间
     * @param MidshcoolId
     * @return
     */
    List<SysLectureLives> selectSysLectureLivesByMidshcoolId(Long MidshcoolId);

    /**
     * 根据咨询会ID查询中学宣讲会底下院校直播间
     * @param lectureId 咨询会ID
     * @return
     */
    List<SysLectureLives> selectSysLectureLivesByLectureId(Long lectureId);

    /**
     * 查询直播间列表（包含中学信息）
     * @param sysLectureLives 查询条件
     * @return 直播间集合（包含中学详细信息）
     */
    List<SysLectureLiveVo> selectSysLectureLivesListWithMiddleSchool(SysLectureLives sysLectureLives);

    /**
     * 根据咨询会ID查询参加的所有高校（去重）
     * @param lectureId 咨询会ID
     * @return 高校简要信息列表
     */
    List<UniversitySimpleVo> selectUniversitiesByLectureId(Long lectureId);

    /**
     * 查询直播间审核详情（包含老师信息和宣讲会信息）
     * 用于中学审核时查看高校直播间详细内容
     * 
     * @param liveId 直播间ID
     * @return 直播间审核详情VO
     */
    LiveReviewVo selectLiveReviewDetailById(Long liveId);
}
