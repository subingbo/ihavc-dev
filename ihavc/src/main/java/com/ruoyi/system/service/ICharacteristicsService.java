package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.Characteristics;

/**
 * 特色信息Service接口
 * 
 * @author ruoyi
 * @date 2025-11-05
 */
public interface ICharacteristicsService 
{
    /**
     * 查询特色信息
     * 
     * @param id 特色信息主键
     * @return 特色信息
     */
    public Characteristics selectCharacteristicsById(Long id);

    /**
     * 查询特色信息列表
     * 
     * @param characteristics 特色信息
     * @return 特色信息集合
     */
    public List<Characteristics> selectCharacteristicsList(Characteristics characteristics);

    /**
     * 新增特色信息
     * 
     * @param characteristics 特色信息
     * @return 结果
     */
    public int insertCharacteristics(Characteristics characteristics);

    /**
     * 修改特色信息
     * 
     * @param characteristics 特色信息
     * @return 结果
     */
    public int updateCharacteristics(Characteristics characteristics);

    /**
     * 批量删除特色信息
     * 
     * @param ids 需要删除的特色信息主键集合
     * @return 结果
     */
    public int deleteCharacteristicsByIds(Long[] ids);

    /**
     * 删除特色信息信息
     * 
     * @param id 特色信息主键
     * @return 结果
     */
    public int deleteCharacteristicsById(Long id);
}
