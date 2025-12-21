package com.ruoyi.system.mapper;

import java.util.List;
import com.ruoyi.system.domain.SysCertification;

/**
 * 认证资料Mapper接口
 * 
 * @author ruoyi
 * @date 2025-12-21
 */
public interface SysCertificationMapper 
{
    /**
     * 查询认证资料
     * 
     * @param certId 认证资料主键
     * @return 认证资料
     */
    public SysCertification selectSysCertificationByCertId(Long certId);

    /**
     * 查询认证资料列表
     * 
     * @param sysCertification 认证资料
     * @return 认证资料集合
     */
    public List<SysCertification> selectSysCertificationList(SysCertification sysCertification);

    /**
     * 新增认证资料
     * 
     * @param sysCertification 认证资料
     * @return 结果
     */
    public int insertSysCertification(SysCertification sysCertification);

    /**
     * 修改认证资料
     * 
     * @param sysCertification 认证资料
     * @return 结果
     */
    public int updateSysCertification(SysCertification sysCertification);

    /**
     * 删除认证资料
     * 
     * @param certId 认证资料主键
     * @return 结果
     */
    public int deleteSysCertificationByCertId(Long certId);

    /**
     * 批量删除认证资料
     * 
     * @param certIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteSysCertificationByCertIds(Long[] certIds);
}
