package com.ruoyi.system.service.impl;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.system.mapper.LiveStreamMapper;
import com.ruoyi.system.domain.LiveStream;
import com.ruoyi.system.service.ILiveStreamService;

/**
 * 直播流信息Service业务层处理
 * 
 * @author ruoyi
 * @date 2025-11-28
 */
@Service
public class LiveStreamServiceImpl implements ILiveStreamService 
{
    @Autowired
    private LiveStreamMapper liveStreamMapper;

    /**
     * 查询直播流信息
     * 
     * @param id 直播流信息主键
     * @return 直播流信息
     */
    @Override
    public LiveStream selectLiveStreamById(Long id)
    {
        return liveStreamMapper.selectLiveStreamById(id);
    }

    /**
     * 查询直播流信息列表
     * 
     * @param liveStream 直播流信息
     * @return 直播流信息
     */
    @Override
    public List<LiveStream> selectLiveStreamList(LiveStream liveStream)
    {
        return liveStreamMapper.selectLiveStreamList(liveStream);
    }

    /**
     * 新增直播流信息
     * 
     * @param liveStream 直播流信息
     * @return 结果
     */
    @Override
    public int insertLiveStream(LiveStream liveStream)
    {
        return liveStreamMapper.insertLiveStream(liveStream);
    }

    /**
     * 修改直播流信息
     * 
     * @param liveStream 直播流信息
     * @return 结果
     */
    @Override
    public int updateLiveStream(LiveStream liveStream)
    {
        return liveStreamMapper.updateLiveStream(liveStream);
    }

    /**
     * 批量删除直播流信息
     * 
     * @param ids 需要删除的直播流信息主键
     * @return 结果
     */
    @Override
    public int deleteLiveStreamByIds(Long[] ids)
    {
        return liveStreamMapper.deleteLiveStreamByIds(ids);
    }

    /**
     * 删除直播流信息信息
     * 
     * @param id 直播流信息主键
     * @return 结果
     */
    @Override
    public int deleteLiveStreamById(Long id)
    {
        return liveStreamMapper.deleteLiveStreamById(id);
    }
}
