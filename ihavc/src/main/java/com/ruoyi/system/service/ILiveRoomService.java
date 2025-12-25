package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.LiveRoom;
import org.springframework.web.multipart.MultipartFile;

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

    /**
     * 上传/更新直播间封面
     *
     * @param id 直播间ID
     * @param file 封面文件
     * @return 封面URL
     * @throws Exception
     */
    public String uploadAndUpdateCover(Long id, MultipartFile file) throws Exception;

    /**
     * 上传直播间封面
     *
     * @param file 封面文件
     * @return 文件路径
     * @throws Exception
     */
    public String uploadCover(MultipartFile file) throws Exception;

    /**
     * 删除直播间封面文件
     *
     * @param coverUrl 封面文件路径
     */
    public void deleteCover(String coverUrl);
}
