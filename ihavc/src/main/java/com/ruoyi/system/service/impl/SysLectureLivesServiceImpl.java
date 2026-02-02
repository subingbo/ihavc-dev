package com.ruoyi.system.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import com.ruoyi.system.domain.vo.LiveReviewVo;
import com.ruoyi.system.domain.vo.SysLectureLiveVo;
import com.ruoyi.system.domain.vo.UniversitySimpleVo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.system.mapper.SysLectureLivesMapper;
import com.ruoyi.system.domain.SysLectureLives;
import com.ruoyi.system.service.ISysLectureLivesService;

/**
 * 查询中学宣讲会的直播间Service业务层处理
 * 
 * @author ruoyi
 * @date 2025-12-17
 */
@Service
public class SysLectureLivesServiceImpl implements ISysLectureLivesService 
{
    @Autowired
    private SysLectureLivesMapper sysLectureLivesMapper;

    /**
     * 查询查询中学宣讲会的直播间
     * 
     * @param id 查询中学宣讲会的直播间主键
     * @return 查询中学宣讲会的直播间
     */
    @Override
    public SysLectureLiveVo selectSysLectureLivesById(Long id)
    {
        return sysLectureLivesMapper.selectSysLectureLivesById(id);
    }

    /**
     * 查询查询中学宣讲会的直播间列表
     * 
     * @param sysLectureLives 查询中学宣讲会的直播间
     * @return 查询中学宣讲会的直播间
     */
    @Override
    public List<SysLectureLives> selectSysLectureLivesList(SysLectureLives sysLectureLives)
    {
        return sysLectureLivesMapper.selectSysLectureLivesList(sysLectureLives);
    }

    /**
     * 新增查询中学宣讲会的直播间
     * 
     * @param sysLectureLives 查询中学宣讲会的直播间
     * @return 结果
     */
    @Override
    public int insertSysLectureLives(SysLectureLives sysLectureLives)
    {
        sysLectureLives.setCreateTime(DateUtils.getNowDate());
        return sysLectureLivesMapper.insertSysLectureLives(sysLectureLives);
    }

    /**
     * 修改查询中学宣讲会的直播间
     * 
     * @param sysLectureLives 查询中学宣讲会的直播间
     * @return 结果
     */
    @Override
    public int updateSysLectureLives(SysLectureLives sysLectureLives)
    {
        sysLectureLives.setUpdateTime(DateUtils.getNowDate());
        return sysLectureLivesMapper.updateSysLectureLives(sysLectureLives);
    }

    /**
     * 批量删除查询中学宣讲会的直播间
     * 
     * @param ids 需要删除的查询中学宣讲会的直播间主键
     * @return 结果
     */
    @Override
    public int deleteSysLectureLivesByIds(Long[] ids)
    {
        return sysLectureLivesMapper.deleteSysLectureLivesByIds(ids);
    }

    /**
     * 删除查询中学宣讲会的直播间信息
     * 
     * @param id 查询中学宣讲会的直播间主键
     * @return 结果
     */
    @Override
    public int deleteSysLectureLivesById(Long id)
    {
        return sysLectureLivesMapper.deleteSysLectureLivesById(id);
    }

    /**
     * 根据id查询中学宣讲会下的所有院校直播间
     * @param MidshcoolId
     * @return
     */
    @Override
    public List<SysLectureLives> selectSysLectureLivesByMidshcoolId(Long MidshcoolId) {
        return sysLectureLivesMapper.selectSysLectureLivesByMidshcoolId(MidshcoolId);
    }

    /**
     * 根据咨询会ID查询中学宣讲会下的所有院校直播间
     * @param lectureId 咨询会ID
     * @return
     */
    @Override
    public List<SysLectureLives> selectSysLectureLivesByLectureId(Long lectureId) {
        return sysLectureLivesMapper.selectSysLectureLivesByLectureId(lectureId);
    }

    /**
     * 查询直播间列表（包含中学信息）
     * @param sysLectureLives 查询条件
     * @return 直播间集合（包含中学详细信息）
     */
    @Override
    public List<SysLectureLiveVo> selectSysLectureLivesListWithMiddleSchool(SysLectureLives sysLectureLives) {
        return sysLectureLivesMapper.selectSysLectureLivesListWithMiddleSchool(sysLectureLives);
    }

    /**
     * 根据咨询会ID查询参加的所有高校（去重）
     * @param lectureId 咨询会ID
     * @return 高校简要信息列表
     */
    @Override
    public List<UniversitySimpleVo> selectUniversitiesByLectureId(Long lectureId) {
        return sysLectureLivesMapper.selectUniversitiesByLectureId(lectureId);
    }

    /**
     * 查询直播间审核详情
     * 用于中学审核时查看高校直播间详细内容
     * 
     * @param liveId 直播间ID
     * @return 直播间审核详情VO
     */
    @Override
    public LiveReviewVo selectLiveReviewDetailById(Long liveId) {
        return sysLectureLivesMapper.selectLiveReviewDetailById(liveId);
    }
}
