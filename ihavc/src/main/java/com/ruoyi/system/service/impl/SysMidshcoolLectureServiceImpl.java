package com.ruoyi.system.service.impl;

import java.util.List;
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
}
