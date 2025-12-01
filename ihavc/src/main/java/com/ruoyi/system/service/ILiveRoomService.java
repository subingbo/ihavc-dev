package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.LiveRoom;

/**
 * 直播间信息Service接口
 * 
 * @author ruoyi
 * @date 2025-11-28
 */
public interface ILiveRoomService 
{
    /**
     * 查询直播间信息
     * 
     * @param id 直播间信息主键
     * @return 直播间信息
     */
    public LiveRoom selectLiveRoomById(Long id);

    /**
     * 查询直播间信息列表
     * 
     * @param liveRoom 直播间信息
     * @return 直播间信息集合
     */
    public List<LiveRoom> selectLiveRoomList(LiveRoom liveRoom);

    /**
     * 新增直播间信息
     * 
     * @param liveRoom 直播间信息
     * @return 结果
     */
    public int insertLiveRoom(LiveRoom liveRoom);

    /**
     * 修改直播间信息
     * 
     * @param liveRoom 直播间信息
     * @return 结果
     */
    public int updateLiveRoom(LiveRoom liveRoom);

    /**
     * 批量删除直播间信息
     * 
     * @param ids 需要删除的直播间信息主键集合
     * @return 结果
     */
    public int deleteLiveRoomByIds(Long[] ids);

    /**
     * 删除直播间信息信息
     * 
     * @param id 直播间信息主键
     * @return 结果
     */
    public int deleteLiveRoomById(Long id);
}
