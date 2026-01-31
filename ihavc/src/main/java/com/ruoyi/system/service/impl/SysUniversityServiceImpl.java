package com.ruoyi.system.service.impl;

import java.util.List;

import com.ruoyi.system.domain.*;
import com.ruoyi.system.domain.vo.SysUniversityVo;
import com.ruoyi.system.mapper.*;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.system.service.ISysUniversityService;

/**
 * 大学信息Service业务层处理
 * 
 * @author subingbo
 * @date 2025-10-24
 */
@Service
public class SysUniversityServiceImpl implements ISysUniversityService 
{
    @Autowired
    private SysUniversityMapper sysUniversityMapper;

    @Autowired
    private UniversityLabelMapper universityLabelMapper;


    @Autowired
    private LabelInfoMapper labelInfoMapper;

    @Autowired
    private UniversityCharacteristicsMapper universityCharacteristicsMapper;

    @Autowired
    private CharacteristicsMapper characteristicsMapper;



    /**
     * 查询大学信息
     * 
     * @param id 大学信息主键
     * @return 大学信息
     */
    @Override
    public SysUniversity selectSysUniversityById(Long id)
    {
        return sysUniversityMapper.selectSysUniversityById(id);
    }

    /**
     * 查询大学信息列表
     * 
     * @param sysUniversity 大学信息
     * @return 大学信息
     */
    @Override
    public List<SysUniversity> selectSysUniversityList(SysUniversity sysUniversity)
    {
        return sysUniversityMapper.selectSysUniversityList(sysUniversity);
    }

    @Override
    public int insertSysUniversity(SysUniversity sysUniversity) {
        return sysUniversityMapper.insertSysUniversity(sysUniversity);
    }

    /**
     * 新增大学信息
     * 
     * @param sysUniversityVo 大学信息
     * @return 结果
     */
    @Override
    public int insertSysUniversity(SysUniversityVo sysUniversityVo)
    {
        // 校验是否存在同名院校
        String name = sysUniversityVo.getName();
        if (name != null && !name.isEmpty()) {
            SysUniversity existingUniversity = sysUniversityMapper.selectSysUniversityByName(name);
            if (existingUniversity != null) {
                throw new RuntimeException("院校名称已存在：" + name);
            }
        }

        Long universityId = sysUniversityVo.getId();

        SysUniversity sysUniversity = new SysUniversity();
        BeanUtils.copyProperties(sysUniversityVo, sysUniversity);

        List<Long> labelIds = sysUniversityVo.getLabelIds();
        if(labelIds != null && labelIds.size() > 0){
            for(Long labelId : labelIds){
                LabelInfo labelInfo = labelInfoMapper.selectLabelInfoById(labelId);
                if(labelInfo != null){
                    UniversityLabel universityLabel = new UniversityLabel();
                    universityLabel.setUniversityId(universityId);
                    universityLabel.setLabelId(labelInfo.getId());
                    universityLabelMapper.insertUniversityLabel(universityLabel);
                }
            }
        }

        List<Long> characIds = sysUniversityVo.getCharacIds();
        if (characIds != null && characIds.size() > 0){
            for(Long characId : characIds){
                Characteristics characteristics = characteristicsMapper.selectCharacteristicsById(characId);
                if (characteristics != null){
                    UniversityCharacteristics universityCharacteristics = new UniversityCharacteristics();
                    universityCharacteristics.setUniversityId(universityId);
                    universityCharacteristics.setCharacteristicsId(characId);
                    universityCharacteristicsMapper.insertUniversityCharacteristics(universityCharacteristics);
                }
            }
        }

        return sysUniversityMapper.insertSysUniversity(sysUniversity);
    }

    /**
     * 修改大学信息
     * 
     * @param sysUniversity 大学信息
     * @return 结果
     */
    @Override
    public int updateSysUniversity(SysUniversity sysUniversity)
    {
        return sysUniversityMapper.updateSysUniversity(sysUniversity);
    }

    /**
     * 批量删除大学信息
     * 
     * @param ids 需要删除的大学信息主键
     * @return 结果
     */
    @Override
    public int deleteSysUniversityByIds(Long[] ids)
    {
        return sysUniversityMapper.deleteSysUniversityByIds(ids);
    }

    /**
     * 删除大学信息信息
     * 
     * @param id 大学信息主键
     * @return 结果
     */
    @Override
    public int deleteSysUniversityById(Long id)
    {
        return sysUniversityMapper.deleteSysUniversityById(id);
    }

    @Override
    public int insertSysUniversityBatch(List<SysUniversity> sysUniversityList) {
        return sysUniversityMapper.insertSysUniversityBatch(sysUniversityList);
    }

}
