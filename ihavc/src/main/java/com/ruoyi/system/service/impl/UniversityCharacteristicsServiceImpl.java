package com.ruoyi.system.service.impl;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.system.mapper.UniversityCharacteristicsMapper;
import com.ruoyi.system.domain.UniversityCharacteristics;
import com.ruoyi.system.service.IUniversityCharacteristicsService;

/**
 * 特色和院校关联Service业务层处理
 * 
 * @author subingbo
 * @date 2025-11-05
 */
@Service
public class UniversityCharacteristicsServiceImpl implements IUniversityCharacteristicsService 
{
    @Autowired
    private UniversityCharacteristicsMapper universityCharacteristicsMapper;

    /**
     * 查询特色和院校关联
     * 
     * @param characteristicsId 特色和院校关联主键
     * @return 特色和院校关联
     */
    @Override
    public UniversityCharacteristics selectUniversityCharacteristicsByCharacteristicsId(Long characteristicsId)
    {
        return universityCharacteristicsMapper.selectUniversityCharacteristicsByCharacteristicsId(characteristicsId);
    }

    /**
     * 查询特色和院校关联列表
     * 
     * @param universityCharacteristics 特色和院校关联
     * @return 特色和院校关联
     */
    @Override
    public List<UniversityCharacteristics> selectUniversityCharacteristicsList(UniversityCharacteristics universityCharacteristics)
    {
        return universityCharacteristicsMapper.selectUniversityCharacteristicsList(universityCharacteristics);
    }

    /**
     * 新增特色和院校关联
     * 
     * @param universityCharacteristics 特色和院校关联
     * @return 结果
     */
    @Override
    public int insertUniversityCharacteristics(UniversityCharacteristics universityCharacteristics)
    {
        return universityCharacteristicsMapper.insertUniversityCharacteristics(universityCharacteristics);
    }

    /**
     * 修改特色和院校关联
     * 
     * @param universityCharacteristics 特色和院校关联
     * @return 结果
     */
    @Override
    public int updateUniversityCharacteristics(UniversityCharacteristics universityCharacteristics)
    {
        return universityCharacteristicsMapper.updateUniversityCharacteristics(universityCharacteristics);
    }

    /**
     * 批量删除特色和院校关联
     * 
     * @param characteristicsIds 需要删除的特色和院校关联主键
     * @return 结果
     */
    @Override
    public int deleteUniversityCharacteristicsByCharacteristicsIds(Long[] characteristicsIds)
    {
        return universityCharacteristicsMapper.deleteUniversityCharacteristicsByCharacteristicsIds(characteristicsIds);
    }

    /**
     * 删除特色和院校关联信息
     * 
     * @param characteristicsId 特色和院校关联主键
     * @return 结果
     */
    @Override
    public int deleteUniversityCharacteristicsByCharacteristicsId(Long characteristicsId)
    {
        return universityCharacteristicsMapper.deleteUniversityCharacteristicsByCharacteristicsId(characteristicsId);
    }
}
