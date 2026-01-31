package com.ruoyi.system.service.impl;

import java.util.List;
import com.ruoyi.system.domain.vo.LectureWithUniversitiesVo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.system.mapper.SysMidshcoolLectureMapper;
import com.ruoyi.system.domain.SysMidshcoolLecture;
import com.ruoyi.system.service.ISysMidshcoolLectureService;

/**
 * 中学在线咨询会信息Service业务层处理
 * 
 * @author ihavc
 * @date 2025-11-15
 */
@Service
public class SysMidshcoolLectureServiceImpl implements ISysMidshcoolLectureService 
{
    @Autowired
    private SysMidshcoolLectureMapper sysMidshcoolLectureMapper;

    /**
     * 查询中学在线咨询会信息
     * 
     * @param id 中学在线咨询会信息主键
     * @return 中学在线咨询会信息
     */
    @Override
    public SysMidshcoolLecture selectSysMidshcoolLectureById(Long id)
    {
        return sysMidshcoolLectureMapper.selectSysMidshcoolLectureById(id);
    }

    /**
     * 查询中学在线咨询会信息列表
     * 
     * @param sysMidshcoolLecture 中学在线咨询会信息
     * @return 中学在线咨询会信息
     */
    @Override
    public List<SysMidshcoolLecture> selectSysMidshcoolLectureList(SysMidshcoolLecture sysMidshcoolLecture)
    {
        return sysMidshcoolLectureMapper.selectSysMidshcoolLectureList(sysMidshcoolLecture);
    }

    /**
     * 新增中学在线咨询会信息
     * 
     * @param sysMidshcoolLecture 中学在线咨询会信息
     * @return 结果
     */
    @Override
    public int insertSysMidshcoolLecture(SysMidshcoolLecture sysMidshcoolLecture)
    {
        return sysMidshcoolLectureMapper.insertSysMidshcoolLecture(sysMidshcoolLecture);
    }

    /**
     * 修改中学在线咨询会信息
     * 
     * @param sysMidshcoolLecture 中学在线咨询会信息
     * @return 结果
     */
    @Override
    public int updateSysMidshcoolLecture(SysMidshcoolLecture sysMidshcoolLecture)
    {
        return sysMidshcoolLectureMapper.updateSysMidshcoolLecture(sysMidshcoolLecture);
    }

    /**
     * 批量删除中学在线咨询会信息
     * 
     * @param ids 需要删除的中学在线咨询会信息主键
     * @return 结果
     */
    @Override
    public int deleteSysMidshcoolLectureByIds(Long[] ids)
    {
        return sysMidshcoolLectureMapper.deleteSysMidshcoolLectureByIds(ids);
    }

    /**
     * 删除中学在线咨询会信息信息
     * 
     * @param id 中学在线咨询会信息主键
     * @return 结果
     */
    @Override
    public int deleteSysMidshcoolLectureById(Long id)
    {
        return sysMidshcoolLectureMapper.deleteSysMidshcoolLectureById(id);
    }

    /**
     * 按分钟时间查询中学在线咨询会信息
     *
     * @param minuteTime 分钟时间字符串（格式：yyyy-MM-dd HH:mm）
     * @return 中学在线咨询会信息集合
     */
    @Override
    public List<SysMidshcoolLecture> selectSysMidshcoolLectureByMinuteTime(String minuteTime)
    {
        return sysMidshcoolLectureMapper.selectSysMidshcoolLectureByMinuteTime(minuteTime);
    }

    /**
     * 按时间范围查询中学在线咨询会信息（精确到分钟）
     *
     * @param sysMidshcoolLecture 包含开始时间和结束时间的查询对象
     * @return 中学在线咨询会信息集合
     */
    @Override
    public List<SysMidshcoolLecture> selectSysMidshcoolLectureByTimeRange(SysMidshcoolLecture sysMidshcoolLecture)
    {
        return sysMidshcoolLectureMapper.selectSysMidshcoolLectureByTimeRange(sysMidshcoolLecture);
    }

    /**
     * 查询当前分钟的中学在线咨询会信息
     *
     * @return 中学在线咨询会信息集合
     */
    @Override
    public List<SysMidshcoolLecture> selectSysMidshcoolLectureByCurrentMinute()
    {
        return sysMidshcoolLectureMapper.selectSysMidshcoolLectureByCurrentMinute();
    }

    /**
     * 按开始时间查询中学在线咨询会信息（精确到分钟）
     *
     * @param startTime 开始时间
     * @return 中学在线咨询会信息集合
     */
    @Override
    public List<SysMidshcoolLecture> selectSysMidshcoolLectureByStartTime(String startTime)
    {
        return sysMidshcoolLectureMapper.selectSysMidshcoolLectureByStartTime(startTime);
    }

    /**
     * 按结束时间查询中学在线咨询会信息（精确到分钟）
     *
     * @param endTime 结束时间
     * @return 中学在线咨询会信息集合
     */
    @Override
    public List<SysMidshcoolLecture> selectSysMidshcoolLectureByEndTime(String endTime)
    {
        return sysMidshcoolLectureMapper.selectSysMidshcoolLectureByEndTime(endTime);
    }

    /**
     * 根据咨询会ID查询咨询会信息及参加的所有高校
     *
     * @param lectureId 咨询会ID
     * @return 咨询会及高校信息
     */
    @Override
    public LectureWithUniversitiesVo selectLectureWithUniversitiesByLectureId(Long lectureId)
    {
        return sysMidshcoolLectureMapper.selectLectureWithUniversitiesByLectureId(lectureId);
    }

    /**
     * 根据中学名查询所有宣讲会信息及参加的所有高校
     *
     * @param schoolName 中学名
     * @return 宣讲会及高校信息集合
     */
    @Override
    public List<LectureWithUniversitiesVo> selectLecturesWithUniversitiesBySchoolName(String schoolName)
    {
        return sysMidshcoolLectureMapper.selectLecturesWithUniversitiesBySchoolName(schoolName);
    }

}
