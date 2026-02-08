package com.ruoyi.system.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.system.mapper.SysOpenLiveroomMapper;
import com.ruoyi.system.domain.SysOpenLiveroom;
import com.ruoyi.system.service.ISysOpenLiveroomService;

/**
 * 开放日直播间Service业务层处理
 * 
 * @author ruoyi
 * @date 2026-02-08
 */
@Service
public class SysOpenLiveroomServiceImpl implements ISysOpenLiveroomService 
{
    @Autowired
    private SysOpenLiveroomMapper sysOpenLiveroomMapper;

    /**
     * 查询开放日直播间
     * 
     * @param id 开放日直播间主键
     * @return 开放日直播间
     */
    @Override
    public SysOpenLiveroom selectSysOpenLiveroomById(Long id)
    {
        return sysOpenLiveroomMapper.selectSysOpenLiveroomById(id);
    }

    /**
     * 查询开放日直播间列表
     * 
     * @param sysOpenLiveroom 开放日直播间
     * @return 开放日直播间
     */
    @Override
    public List<SysOpenLiveroom> selectSysOpenLiveroomList(SysOpenLiveroom sysOpenLiveroom)
    {
        return sysOpenLiveroomMapper.selectSysOpenLiveroomList(sysOpenLiveroom);
    }

    /**
     * 新增开放日直播间
     * 
     * @param sysOpenLiveroom 开放日直播间
     * @return 结果
     */
    @Override
    public int insertSysOpenLiveroom(SysOpenLiveroom sysOpenLiveroom)
    {
        sysOpenLiveroom.setCreateTime(DateUtils.getNowDate());
        return sysOpenLiveroomMapper.insertSysOpenLiveroom(sysOpenLiveroom);
    }

    /**
     * 修改开放日直播间
     * 
     * @param sysOpenLiveroom 开放日直播间
     * @return 结果
     */
    @Override
    public int updateSysOpenLiveroom(SysOpenLiveroom sysOpenLiveroom)
    {
        sysOpenLiveroom.setUpdateTime(DateUtils.getNowDate());
        return sysOpenLiveroomMapper.updateSysOpenLiveroom(sysOpenLiveroom);
    }

    /**
     * 批量删除开放日直播间
     * 
     * @param ids 需要删除的开放日直播间主键
     * @return 结果
     */
    @Override
    public int deleteSysOpenLiveroomByIds(Long[] ids)
    {
        return sysOpenLiveroomMapper.deleteSysOpenLiveroomByIds(ids);
    }

    /**
     * 删除开放日直播间信息
     * 
     * @param id 开放日直播间主键
     * @return 结果
     */
    @Override
    public int deleteSysOpenLiveroomById(Long id)
    {
        return sysOpenLiveroomMapper.deleteSysOpenLiveroomById(id);
    }
}
