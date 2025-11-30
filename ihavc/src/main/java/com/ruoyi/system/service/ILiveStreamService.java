package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.LiveStream;

/**
 * 直播流信息Service接口
 * 
 * @author ruoyi
 * @date 2025-11-28
 */
public interface ILiveStreamService 
{
    /**
     * 查询直播流信息
     * 
     * @param id 直播流信息主键
     * @return 直播流信息
     */
    public LiveStream selectLiveStreamById(Long id);

    /**
     * 查询直播流信息列表
     * 
     * @param liveStream 直播流信息
     * @return 直播流信息集合
     */
    public List<LiveStream> selectLiveStreamList(LiveStream liveStream);

    /**
     * 新增直播流信息
     * 
     * @param liveStream 直播流信息
     * @return 结果
     */
    public int insertLiveStream(LiveStream liveStream);

    /**
     * 修改直播流信息
     * 
     * @param liveStream 直播流信息
     * @return 结果
     */
    public int updateLiveStream(LiveStream liveStream);

    /**
     * 批量删除直播流信息
     * 
     * @param ids 需要删除的直播流信息主键集合
     * @return 结果
     */
    public int deleteLiveStreamByIds(Long[] ids);

    /**
     * 删除直播流信息信息
     * 
     * @param id 直播流信息主键
     * @return 结果
     */
    public int deleteLiveStreamById(Long id);
}
