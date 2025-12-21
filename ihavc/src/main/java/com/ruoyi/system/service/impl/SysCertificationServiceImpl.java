package com.ruoyi.system.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.system.mapper.SysCertificationMapper;
import com.ruoyi.system.domain.SysCertification;
import com.ruoyi.system.service.ISysCertificationService;

/**
 * 认证资料Service业务层处理
 * 
 * @author ruoyi
 * @date 2025-12-21
 */
@Service
public class SysCertificationServiceImpl implements ISysCertificationService 
{
    @Autowired
    private SysCertificationMapper sysCertificationMapper;

    /**
     * 查询认证资料
     * 
     * @param certId 认证资料主键
     * @return 认证资料
     */
    @Override
    public SysCertification selectSysCertificationByCertId(Long certId)
    {
        return sysCertificationMapper.selectSysCertificationByCertId(certId);
    }

    /**
     * 查询认证资料列表
     * 
     * @param sysCertification 认证资料
     * @return 认证资料
     */
    @Override
    public List<SysCertification> selectSysCertificationList(SysCertification sysCertification)
    {
        return sysCertificationMapper.selectSysCertificationList(sysCertification);
    }

    /**
     * 新增认证资料
     * 
     * @param sysCertification 认证资料
     * @return 结果
     */
    @Override
    public int insertSysCertification(SysCertification sysCertification)
    {
        sysCertification.setCreateTime(DateUtils.getNowDate());
        return sysCertificationMapper.insertSysCertification(sysCertification);
    }

    /**
     * 修改认证资料
     * 
     * @param sysCertification 认证资料
     * @return 结果
     */
    @Override
    public int updateSysCertification(SysCertification sysCertification)
    {
        sysCertification.setUpdateTime(DateUtils.getNowDate());
        return sysCertificationMapper.updateSysCertification(sysCertification);
    }

    /**
     * 批量删除认证资料
     * 
     * @param certIds 需要删除的认证资料主键
     * @return 结果
     */
    @Override
    public int deleteSysCertificationByCertIds(Long[] certIds)
    {
        return sysCertificationMapper.deleteSysCertificationByCertIds(certIds);
    }

    /**
     * 删除认证资料信息
     * 
     * @param certId 认证资料主键
     * @return 结果
     */
    @Override
    public int deleteSysCertificationByCertId(Long certId)
    {
        return sysCertificationMapper.deleteSysCertificationByCertId(certId);
    }
}
