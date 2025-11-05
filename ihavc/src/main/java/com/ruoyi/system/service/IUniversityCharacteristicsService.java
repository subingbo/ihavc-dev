package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.UniversityCharacteristics;

/**
 * 特色和院校关联Service接口
 * 
 * @author subingbo
 * @date 2025-11-05
 */
public interface IUniversityCharacteristicsService 
{
    /**
     * 查询特色和院校关联
     * 
     * @param characteristicsId 特色和院校关联主键
     * @return 特色和院校关联
     */
    public UniversityCharacteristics selectUniversityCharacteristicsByCharacteristicsId(Long characteristicsId);

    /**
     * 查询特色和院校关联列表
     * 
     * @param universityCharacteristics 特色和院校关联
     * @return 特色和院校关联集合
     */
    public List<UniversityCharacteristics> selectUniversityCharacteristicsList(UniversityCharacteristics universityCharacteristics);

    /**
     * 新增特色和院校关联
     * 
     * @param universityCharacteristics 特色和院校关联
     * @return 结果
     */
    public int insertUniversityCharacteristics(UniversityCharacteristics universityCharacteristics);

    /**
     * 修改特色和院校关联
     * 
     * @param universityCharacteristics 特色和院校关联
     * @return 结果
     */
    public int updateUniversityCharacteristics(UniversityCharacteristics universityCharacteristics);

    /**
     * 批量删除特色和院校关联
     * 
     * @param characteristicsIds 需要删除的特色和院校关联主键集合
     * @return 结果
     */
    public int deleteUniversityCharacteristicsByCharacteristicsIds(Long[] characteristicsIds);

    /**
     * 删除特色和院校关联信息
     * 
     * @param characteristicsId 特色和院校关联主键
     * @return 结果
     */
    public int deleteUniversityCharacteristicsByCharacteristicsId(Long characteristicsId);
}
