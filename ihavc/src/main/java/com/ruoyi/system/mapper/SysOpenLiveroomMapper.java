package com.ruoyi.system.mapper;

import java.util.List;
import com.ruoyi.system.domain.SysOpenLiveroom;

/**
 * 开放日直播间Mapper接口
 * 
 * @author ruoyi
 * @date 2026-02-08
 */
public interface SysOpenLiveroomMapper 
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
     * 删除开放日直播间
     * 
     * @param id 开放日直播间主键
     * @return 结果
     */
    public int deleteSysOpenLiveroomById(Long id);

    /**
     * 批量删除开放日直播间
     * 
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteSysOpenLiveroomByIds(Long[] ids);
}
