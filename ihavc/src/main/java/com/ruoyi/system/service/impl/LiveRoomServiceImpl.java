package com.ruoyi.system.service.impl;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.system.mapper.LiveRoomMapper;
import com.ruoyi.system.domain.LiveRoom;
import com.ruoyi.system.service.ILiveRoomService;

/**
 * 直播间信息Service业务层处理
 * 
 * @author ruoyi
 * @date 2025-11-28
 */
@Service
public class LiveRoomServiceImpl implements ILiveRoomService 
{
    @Autowired
    private LiveRoomMapper liveRoomMapper;

    /**
     * 查询直播间信息
     * 
     * @param id 直播间信息主键
     * @return 直播间信息
     */
    @Override
    public LiveRoom selectLiveRoomById(Long id)
    {
        return liveRoomMapper.selectLiveRoomById(id);
    }

    /**
     * 查询直播间信息列表
     * 
     * @param liveRoom 直播间信息
     * @return 直播间信息
     */
    @Override
    public List<LiveRoom> selectLiveRoomList(LiveRoom liveRoom)
    {
        return liveRoomMapper.selectLiveRoomList(liveRoom);
    }

    /**
     * 新增直播间信息
     * 
     * @param liveRoom 直播间信息
     * @return 结果
     */
    @Override
    public int insertLiveRoom(LiveRoom liveRoom)
    {
        return liveRoomMapper.insertLiveRoom(liveRoom);
    }

    /**
     * 修改直播间信息
     * 
     * @param liveRoom 直播间信息
     * @return 结果
     */
    @Override
    public int updateLiveRoom(LiveRoom liveRoom)
    {
        return liveRoomMapper.updateLiveRoom(liveRoom);
    }

    /**
     * 批量删除直播间信息
     * 
     * @param ids 需要删除的直播间信息主键
     * @return 结果
     */
    @Override
    public int deleteLiveRoomByIds(Long[] ids)
    {
        return liveRoomMapper.deleteLiveRoomByIds(ids);
    }

    /**
     * 删除直播间信息信息
     * 
     * @param id 直播间信息主键
     * @return 结果
     */
    @Override
    public int deleteLiveRoomById(Long id)
    {
        return liveRoomMapper.deleteLiveRoomById(id);
    }
}
