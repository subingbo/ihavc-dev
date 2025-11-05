package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.UniversityLabel;

/**
 * 关联院校和标签Service接口
 * 
 * @author subingbo
 * @date 2025-10-20
 */
public interface IUniversityLabelService 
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
     * 批量删除关联院校和标签
     * 
     * @param ids 需要删除的关联院校和标签主键集合
     * @return 结果
     */
    public int deleteUniversityLabelByIds(Long[] ids);

    /**
     * 删除关联院校和标签信息
     * 
     * @param id 关联院校和标签主键
     * @return 结果
     */
    public int deleteUniversityLabelById(Long id);
}
