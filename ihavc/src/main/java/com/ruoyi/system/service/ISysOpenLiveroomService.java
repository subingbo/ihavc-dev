package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.SysOpenLiveroom;

/**
 * 开放日直播间Service接口
 * 
 * @author ruoyi
 * @date 2026-02-08
 */
public interface ISysOpenLiveroomService 
{
    /**
     * 查询开放日直播间
     * 
     * @param id 开放日直播间主键
     * @return 开放日直播间
     */
    public SysOpenLiveroom selectSysOpenLiveroomById(Long id);

    /**
     * 查询开放日直播间列表
     * 
     * @param sysOpenLiveroom 开放日直播间
     * @return 开放日直播间集合
     */
    public List<SysOpenLiveroom> selectSysOpenLiveroomList(SysOpenLiveroom sysOpenLiveroom);

    /**
     * 新增开放日直播间
     * 
     * @param sysOpenLiveroom 开放日直播间
     * @return 结果
     */
    public int insertSysOpenLiveroom(SysOpenLiveroom sysOpenLiveroom);

    /**
     * 修改开放日直播间
     * 
     * @param sysOpenLiveroom 开放日直播间
     * @return 结果
     */
    public int updateSysOpenLiveroom(SysOpenLiveroom sysOpenLiveroom);

    /**
     * 批量删除开放日直播间
     * 
     * @param ids 需要删除的开放日直播间主键集合
     * @return 结果
     */
    public int deleteSysOpenLiveroomByIds(Long[] ids);

    /**
     * 删除开放日直播间信息
     * 
     * @param id 开放日直播间主键
     * @return 结果
     */
    public int deleteSysOpenLiveroomById(Long id);
}
