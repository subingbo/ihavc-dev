package com.ruoyi.system.mapper;

import java.util.List;
import java.util.Map;

import com.ruoyi.system.domain.SysMidshcoolLecture;
import com.ruoyi.system.domain.vo.LectureWithUniversitiesVo;

/**
 * 中学在线咨询会信息Mapper接口
 * 
 * @author ihavc
 * @date 2025-11-15
 */
public interface SysMidshcoolLectureMapper 
{
    /**
     * 查询中学在线咨询会信息
     * 
     * @param id 中学在线咨询会信息主键
     * @return 中学在线咨询会信息
     */
    public SysMidshcoolLecture selectSysMidshcoolLectureById(Long id);

    /**
     * 查询中学在线咨询会信息列表
     * 
     * @param sysMidshcoolLecture 中学在线咨询会信息
     * @return 中学在线咨询会信息集合
     */
    public List<SysMidshcoolLecture> selectSysMidshcoolLectureList(SysMidshcoolLecture sysMidshcoolLecture);

    /**
     * 新增中学在线咨询会信息
     * 
     * @param sysMidshcoolLecture 中学在线咨询会信息
     * @return 结果
     */
    public int insertSysMidshcoolLecture(SysMidshcoolLecture sysMidshcoolLecture);

    /**
     * 修改中学在线咨询会信息
     * 
     * @param sysMidshcoolLecture 中学在线咨询会信息
     * @return 结果
     */
    public int updateSysMidshcoolLecture(SysMidshcoolLecture sysMidshcoolLecture);

    /**
     * 删除中学在线咨询会信息
     * 
     * @param id 中学在线咨询会信息主键
     * @return 结果
     */
    public int deleteSysMidshcoolLectureById(Long id);

    /**
     * 批量删除中学在线咨询会信息
     * 
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteSysMidshcoolLectureByIds(Long[] ids);

    /**
     * 按分钟时间查询中学在线咨询会信息
     *
     * @param minuteTime 分钟时间字符串（格式：yyyy-MM-dd HH:mm）
     * @return 中学在线咨询会信息集合
     */
    public List<SysMidshcoolLecture> selectSysMidshcoolLectureByMinuteTime(String minuteTime);

    /**
     * 按时间范围查询中学在线咨询会信息（精确到分钟）
     *
     * @param sysMidshcoolLecture 包含开始时间和结束时间的查询对象
     * @return 中学在线咨询会信息集合
     */
    public List<SysMidshcoolLecture> selectSysMidshcoolLectureByTimeRange(SysMidshcoolLecture sysMidshcoolLecture);

    /**
     * 查询当前分钟的中学在线咨询会信息
     *
     * @return 中学在线咨询会信息集合
     */
    public List<SysMidshcoolLecture> selectSysMidshcoolLectureByCurrentMinute();

    /**
     * 按开始时间查询中学在线咨询会信息（精确到分钟）
     *
     * @param startTime 开始时间
     * @return 中学在线咨询会信息集合
     */
    public List<SysMidshcoolLecture> selectSysMidshcoolLectureByStartTime(String startTime);

    /**
     * 按结束时间查询中学在线咨询会信息（精确到分钟）
     *
     * @param endTime 结束时间
     * @return 中学在线咨询会信息集合
     */
    public List<SysMidshcoolLecture> selectSysMidshcoolLectureByEndTime(String endTime);

    /**
     * 根据咨询会ID查询咨询会信息及参加的所有高校
     * 
     * @param lectureId 咨询会ID
     * @return 咨询会及高校信息
     */
    public LectureWithUniversitiesVo selectLectureWithUniversitiesByLectureId(Long lectureId);

    /**
     * 根据中学名查询所有宣讲会信息及参加的所有高校
     * 
     * @param schoolName 中学名
     * @return 宣讲会及高校信息集合
     */
    public List<LectureWithUniversitiesVo> selectLecturesWithUniversitiesBySchoolName(String schoolName);

}
