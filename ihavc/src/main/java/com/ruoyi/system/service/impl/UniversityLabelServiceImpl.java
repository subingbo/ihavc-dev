package com.ruoyi.system.service.impl;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.ArrayList;
import com.ruoyi.common.utils.StringUtils;
import org.springframework.transaction.annotation.Transactional;
import com.ruoyi.system.domain.LabelInfo;
import com.ruoyi.system.mapper.UniversityLabelMapper;
import com.ruoyi.system.domain.UniversityLabel;
import com.ruoyi.system.service.IUniversityLabelService;

/**
 * 关联院校和标签Service业务层处理
 * 
 * @author subingbo
 * @date 2025-10-20
 */
@Service
public class UniversityLabelServiceImpl implements IUniversityLabelService 
{
    @Autowired
    private UniversityLabelMapper universityLabelMapper;

    /**
     * 查询关联院校和标签
     * 
     * @param id 关联院校和标签主键
     * @return 关联院校和标签
     */
    @Override
    public List<UniversityLabel> selectUniversityLabelById(Long id)
    {
        return universityLabelMapper.selectUniversityLabelById(id);
    }

    /**
     * 查询关联院校和标签列表
     * 
     * @param universityLabel 关联院校和标签
     * @return 关联院校和标签
     */
    @Override
    public List<UniversityLabel> selectUniversityLabelList(UniversityLabel universityLabel)
    {
        return universityLabelMapper.selectUniversityLabelList(universityLabel);
    }

    /**
     * 新增关联院校和标签
     * 
     * @param universityLabel 关联院校和标签
     * @return 结果
     */
    @Transactional
    @Override
    public int insertUniversityLabel(UniversityLabel universityLabel)
    {
        int rows = universityLabelMapper.insertUniversityLabel(universityLabel);
        insertLabelInfo(universityLabel);
        return rows;
    }

    /**
     * 修改关联院校和标签
     * 
     * @param universityLabel 关联院校和标签
     * @return 结果
     */
    @Transactional
    @Override
    public int updateUniversityLabel(UniversityLabel universityLabel)
    {
        universityLabelMapper.deleteLabelInfoById(universityLabel.getId());
        insertLabelInfo(universityLabel);
        return universityLabelMapper.updateUniversityLabel(universityLabel);
    }

    /**
     * 批量删除关联院校和标签
     * 
     * @param ids 需要删除的关联院校和标签主键
     * @return 结果
     */
    @Transactional
    @Override
    public int deleteUniversityLabelByIds(Long[] ids)
    {
        universityLabelMapper.deleteLabelInfoByIds(ids);
        return universityLabelMapper.deleteUniversityLabelByIds(ids);
    }

    /**
     * 删除关联院校和标签信息
     * 
     * @param id 关联院校和标签主键
     * @return 结果
     */
    @Transactional
    @Override
    public int deleteUniversityLabelById(Long id)
    {
        universityLabelMapper.deleteLabelInfoById(id);
        return universityLabelMapper.deleteUniversityLabelById(id);
    }

    /**
     * 新增${subTable.functionName}信息
     * 
     * @param universityLabel 关联院校和标签对象
     */
    public void insertLabelInfo(UniversityLabel universityLabel)
    {
        List<LabelInfo> labelInfoList = universityLabel.getLabelInfoList();
        Long id = universityLabel.getId();
        if (StringUtils.isNotNull(labelInfoList))
        {
            List<LabelInfo> list = new ArrayList<LabelInfo>();
            for (LabelInfo labelInfo : labelInfoList)
            {
                labelInfo.setId(id);
                list.add(labelInfo);
            }
            if (list.size() > 0)
            {
                universityLabelMapper.batchLabelInfo(list);
            }
        }
    }
}
