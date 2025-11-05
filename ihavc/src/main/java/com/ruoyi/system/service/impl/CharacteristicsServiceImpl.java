package com.ruoyi.system.service.impl;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.system.mapper.CharacteristicsMapper;
import com.ruoyi.system.domain.Characteristics;
import com.ruoyi.system.service.ICharacteristicsService;

/**
 * 特色信息Service业务层处理
 * 
 * @author ruoyi
 * @date 2025-11-05
 */
@Service
public class CharacteristicsServiceImpl implements ICharacteristicsService 
{
    @Autowired
    private CharacteristicsMapper characteristicsMapper;

    /**
     * 查询特色信息
     * 
     * @param id 特色信息主键
     * @return 特色信息
     */
    @Override
    public Characteristics selectCharacteristicsById(Long id)
    {
        return characteristicsMapper.selectCharacteristicsById(id);
    }

    /**
     * 查询特色信息列表
     * 
     * @param characteristics 特色信息
     * @return 特色信息
     */
    @Override
    public List<Characteristics> selectCharacteristicsList(Characteristics characteristics)
    {
        return characteristicsMapper.selectCharacteristicsList(characteristics);
    }

    /**
     * 新增特色信息
     * 
     * @param characteristics 特色信息
     * @return 结果
     */
    @Override
    public int insertCharacteristics(Characteristics characteristics)
    {
        return characteristicsMapper.insertCharacteristics(characteristics);
    }

    /**
     * 修改特色信息
     * 
     * @param characteristics 特色信息
     * @return 结果
     */
    @Override
    public int updateCharacteristics(Characteristics characteristics)
    {
        return characteristicsMapper.updateCharacteristics(characteristics);
    }

    /**
     * 批量删除特色信息
     * 
     * @param ids 需要删除的特色信息主键
     * @return 结果
     */
    @Override
    public int deleteCharacteristicsByIds(Long[] ids)
    {
        return characteristicsMapper.deleteCharacteristicsByIds(ids);
    }

    /**
     * 删除特色信息信息
     * 
     * @param id 特色信息主键
     * @return 结果
     */
    @Override
    public int deleteCharacteristicsById(Long id)
    {
        return characteristicsMapper.deleteCharacteristicsById(id);
    }
}
