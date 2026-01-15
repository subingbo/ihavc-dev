package com.ruoyi.system.service;

import java.util.List;
import org.apache.ibatis.annotations.Param;
import com.ruoyi.system.domain.SysUniversityLectureStatus;

/**
 * 院校报名中学宣讲会的状态表Service接口
 * 
 * @author ruoyi
 * @date 2025-12-27
 */
public interface ISysUniversityLectureStatusService 
{
    /**
     * 查询院校报名中学宣讲会的状态表
     * 
     * @param liveId 院校直播间id
     * @return 院校报名中学宣讲会的状态表
     */
    public SysUniversityLectureStatus selectSysUniversityLectureStatusByLiveId(Long liveId);

    /**
     * 根据院校直播间id和宣讲会id查询报名状态
     * 
     * @param liveId 院校直播间id
     * @param lectureId 宣讲会id
     * @return 报名状态
     */
    public SysUniversityLectureStatus selectByLiveIdAndLectureId(@Param("liveId") Long liveId, @Param("lectureId") Long lectureId);

    /**
     * 查询院校报名中学宣讲会的状态表列表
     * 
     * @param sysUniversityLectureStatus 院校报名中学宣讲会的状态表
     * @return 院校报名中学宣讲会的状态表集合
     */
    public List<SysUniversityLectureStatus> selectSysUniversityLectureStatusList(SysUniversityLectureStatus sysUniversityLectureStatus);

    /**
     * 新增院校报名中学宣讲会的状态表
     * 
     * @param sysUniversityLectureStatus 院校报名中学宣讲会的状态表
     * @return 结果
     */
    public int insertSysUniversityLectureStatus(SysUniversityLectureStatus sysUniversityLectureStatus);

    /**
     * 修改院校报名中学宣讲会的状态表
     * 
     * @param sysUniversityLectureStatus 院校报名中学宣讲会的状态表
     * @return 结果
     */
    public int updateSysUniversityLectureStatus(SysUniversityLectureStatus sysUniversityLectureStatus);

    /**
     * 批量删除院校报名中学宣讲会的状态表
     * 
     * @param liveIds 需要删除的院校直播间id集合
     * @return 结果
     */
    public int deleteSysUniversityLectureStatusByLiveIds(Long[] liveIds);

    /**
     * 删除院校报名中学宣讲会的状态表信息
     * 
     * @param liveId 院校直播间id
     * @return 结果
     */
    public int deleteSysUniversityLectureStatusByLiveId(Long liveId);
}
