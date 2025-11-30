package com.ruoyi.system.mapper;

import java.util.List;
import com.ruoyi.system.domain.LiveStream;

/**
 * 直播流信息Mapper接口
 * 
 * @author ruoyi
 * @date 2025-11-28
 */
public interface LiveStreamMapper 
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
     * 删除直播流信息
     * 
     * @param id 直播流信息主键
     * @return 结果
     */
    public int deleteLiveStreamById(Long id);

    /**
     * 批量删除直播流信息
     * 
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteLiveStreamByIds(Long[] ids);


}
