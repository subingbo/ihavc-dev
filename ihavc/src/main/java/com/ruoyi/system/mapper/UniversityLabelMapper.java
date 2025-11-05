package com.ruoyi.system.mapper;

import java.util.List;
import com.ruoyi.system.domain.UniversityLabel;
import com.ruoyi.system.domain.LabelInfo;

/**
 * 关联院校和标签Mapper接口
 * 
 * @author subingbo
 * @date 2025-10-20
 */
public interface UniversityLabelMapper 
{
    /**
     * 查询关联院校和标签
     * 
     * @param universityId 关联院校和标签主键
     * @return 关联院校和标签
     */
    public List<UniversityLabel> selectUniversityLabelById(Long universityId);

    /**
     * 查询关联院校和标签列表
     * 
     * @param universityLabel 关联院校和标签
     * @return 关联院校和标签集合
     */
    public List<UniversityLabel> selectUniversityLabelList(UniversityLabel universityLabel);

    /**
     * 新增关联院校和标签
     * 
     * @param universityLabel 关联院校和标签
     * @return 结果
     */
    public int insertUniversityLabel(UniversityLabel universityLabel);

    /**
     * 修改关联院校和标签
     * 
     * @param universityLabel 关联院校和标签
     * @return 结果
     */
    public int updateUniversityLabel(UniversityLabel universityLabel);

    /**
     * 删除关联院校和标签
     * 
     * @param id 关联院校和标签主键
     * @return 结果
     */
    public int deleteUniversityLabelById(Long id);

    /**
     * 批量删除关联院校和标签
     * 
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteUniversityLabelByIds(Long[] ids);

    /**
     * 批量删除${subTable.functionName}
     * 
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteLabelInfoByIds(Long[] ids);
    
    /**
     * 批量新增${subTable.functionName}
     * 
     * @param labelInfoList ${subTable.functionName}列表
     * @return 结果
     */
    public int batchLabelInfo(List<LabelInfo> labelInfoList);
    

    /**
     * 通过关联院校和标签主键删除${subTable.functionName}信息
     * 
     * @param id 关联院校和标签ID
     * @return 结果
     */
    public int deleteLabelInfoById(Long id);
}
