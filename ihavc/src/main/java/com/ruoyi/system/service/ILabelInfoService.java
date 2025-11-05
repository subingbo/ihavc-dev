package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.LabelInfo;

/**
 * 查询标签信息Service接口
 * 
 * @author subingbo
 * @date 2025-11-05
 */
public interface ILabelInfoService 
{
    /**
     * 查询查询标签信息
     * 
     * @param id 查询标签信息主键
     * @return 查询标签信息
     */
    public LabelInfo selectLabelInfoById(Long id);

    /**
     * 查询查询标签信息列表
     * 
     * @param labelInfo 查询标签信息
     * @return 查询标签信息集合
     */
    public List<LabelInfo> selectLabelInfoList(LabelInfo labelInfo);

    /**
     * 新增查询标签信息
     * 
     * @param labelInfo 查询标签信息
     * @return 结果
     */
    public int insertLabelInfo(LabelInfo labelInfo);

    /**
     * 修改查询标签信息
     * 
     * @param labelInfo 查询标签信息
     * @return 结果
     */
    public int updateLabelInfo(LabelInfo labelInfo);

    /**
     * 批量删除查询标签信息
     * 
     * @param ids 需要删除的查询标签信息主键集合
     * @return 结果
     */
    public int deleteLabelInfoByIds(Long[] ids);

    /**
     * 删除查询标签信息信息
     * 
     * @param id 查询标签信息主键
     * @return 结果
     */
    public int deleteLabelInfoById(Long id);
}
