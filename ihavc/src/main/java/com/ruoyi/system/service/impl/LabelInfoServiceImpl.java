package com.ruoyi.system.service.impl;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.system.mapper.LabelInfoMapper;
import com.ruoyi.system.domain.LabelInfo;
import com.ruoyi.system.service.ILabelInfoService;

/**
 * 查询标签信息Service业务层处理
 * 
 * @author subingbo
 * @date 2025-11-05
 */
@Service
public class LabelInfoServiceImpl implements ILabelInfoService 
{
    @Autowired
    private LabelInfoMapper labelInfoMapper;

    /**
     * 查询查询标签信息
     * 
     * @param id 查询标签信息主键
     * @return 查询标签信息
     */
    @Override
    public LabelInfo selectLabelInfoById(Long id)
    {
        return labelInfoMapper.selectLabelInfoById(id);
    }

    /**
     * 查询查询标签信息列表
     * 
     * @param labelInfo 查询标签信息
     * @return 查询标签信息
     */
    @Override
    public List<LabelInfo> selectLabelInfoList(LabelInfo labelInfo)
    {
        return labelInfoMapper.selectLabelInfoList(labelInfo);
    }

    /**
     * 新增查询标签信息
     * 
     * @param labelInfo 查询标签信息
     * @return 结果
     */
    @Override
    public int insertLabelInfo(LabelInfo labelInfo)
    {
        return labelInfoMapper.insertLabelInfo(labelInfo);
    }

    /**
     * 修改查询标签信息
     * 
     * @param labelInfo 查询标签信息
     * @return 结果
     */
    @Override
    public int updateLabelInfo(LabelInfo labelInfo)
    {
        return labelInfoMapper.updateLabelInfo(labelInfo);
    }

    /**
     * 批量删除查询标签信息
     * 
     * @param ids 需要删除的查询标签信息主键
     * @return 结果
     */
    @Override
    public int deleteLabelInfoByIds(Long[] ids)
    {
        return labelInfoMapper.deleteLabelInfoByIds(ids);
    }

    /**
     * 删除查询标签信息信息
     * 
     * @param id 查询标签信息主键
     * @return 结果
     */
    @Override
    public int deleteLabelInfoById(Long id)
    {
        return labelInfoMapper.deleteLabelInfoById(id);
    }
}
