package com.ruoyi.system.service.impl;

import java.io.File;
import java.util.List;

import com.ruoyi.common.config.RuoYiConfig;
import com.ruoyi.common.utils.StringUtils;
import com.ruoyi.common.utils.file.FileUploadUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.system.mapper.LiveRoomMapper;
import com.ruoyi.system.domain.LiveRoom;
import com.ruoyi.system.service.ILiveRoomService;
import org.springframework.web.multipart.MultipartFile;

/**
 * 直播间信息Service业务层处理
 * 
 * @author ruoyi
 * @date 2025-11-28
 */
@Service
public class LiveRoomServiceImpl implements ILiveRoomService 
{
    private static final Logger logger = LoggerFactory.getLogger(LiveRoomServiceImpl.class);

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

    /**
     * 上传/更新直播间封面
     *
     * @param id 直播间ID
     * @param file 封面文件
     * @return 封面URL
     * @throws Exception
     */
    @Override
    public String uploadAndUpdateCover(Long id, MultipartFile file) throws Exception
    {
        if (file == null || file.isEmpty())
        {
            throw new Exception("上传文件不能为空");
        }

        // 获取直播间信息
        LiveRoom liveRoom = liveRoomMapper.selectLiveRoomById(id);
        if (liveRoom == null)
        {
            throw new Exception("直播间不存在");
        }

        // 删除旧封面
        String oldCoverUrl = liveRoom.getCoverUrl();
        if (StringUtils.isNotEmpty(oldCoverUrl))
        {
            deleteCover(oldCoverUrl);
        }

        // 上传新封面
        String newCoverPath = uploadCover(file);
        
        // 更新数据库
        liveRoom.setCoverUrl(newCoverPath);
        liveRoomMapper.updateLiveRoom(liveRoom);
        
        logger.info("直播间ID: {} 封面更新成功: {}", id, newCoverPath);
        return newCoverPath;
    }

    /**
     * 上传直播间封面
     *
     * @param file 封面文件
     * @return 文件路径
     * @throws Exception
     */
    public String uploadCover(MultipartFile file) throws Exception
    {
        if (file == null || file.isEmpty())
        {
            throw new Exception("上传文件不能为空");
        }

        try
        {
            // 使用直播间封面目录
            String liveRoomCoverPath = RuoYiConfig.getLiveRoomCoverPath();
            String path = FileUploadUtils.upload(liveRoomCoverPath, file);
            logger.info("直播间封面文件保存成功: {}", path);
            return path;
        }
        catch (Exception e)
        {
            logger.error("直播间封面上传失败", e);
            throw new Exception("封面上传失败: " + e.getMessage());
        }
    }

    /**
     * 删除直播间封面文件
     *
     * @param coverUrl 封面文件路径
     */
    public void deleteCover(String coverUrl)
    {
        if (StringUtils.isEmpty(coverUrl))
        {
            return;
        }

        try
        {
            // 将虚拟路径转为物理路径
            String filePath = coverUrl.replace("/profile/", RuoYiConfig.getProfile() + File.separator);
            filePath = filePath.replace("/", File.separator);

            File file = new File(filePath);
            if (file.exists() && file.isFile())
            {
                if (file.delete())
                {
                    logger.info("直播间封面文件删除成功: {}", filePath);
                }
                else
                {
                    logger.warn("直播间封面文件删除失败: {}", filePath);
                }
            }
            else
            {
                logger.warn("直播间封面文件不存在: {}", filePath);
            }
        }
        catch (Exception e)
        {
            logger.error("删除直播间封面文件异常: {}", coverUrl, e);
        }
    }
}
