package com.ruoyi.system.mapper;

import java.util.List;
import com.ruoyi.system.domain.SysMidshcoolLecture;

/**
 * 中学在线咨询会信息Mapper接口
 * 
 * @author ruoyi
 * @date 2025-11-18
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
}
