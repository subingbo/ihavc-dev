package com.ruoyi.system.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import com.ruoyi.system.domain.vo.SysOpenLiveTeacherDetailVo;
import com.ruoyi.system.mapper.SysOpenliveTeacherMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.system.mapper.SysOpenLiveroomMapper;
import com.ruoyi.system.domain.SysOpenLiveroom;
import com.ruoyi.system.domain.SysOpenliveTeacher;
import com.ruoyi.system.service.ISysOpenLiveroomService;
import org.springframework.web.multipart.MultipartFile;
import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.List;
import java.util.UUID;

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


    @Autowired
    private SysOpenliveTeacherMapper sysOpenliveTeacherMapper;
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

    @Override
    public String uploadCover(MultipartFile file)
    {
        if (file == null || file.isEmpty())
        {
            throw new RuntimeException("上传文件不能为空");
        }

        try
        {
            // 获取文件原始名称
            String originalFilename = file.getOriginalFilename();
            if (originalFilename == null)
            {
                throw new RuntimeException("文件名不能为空");
            }

            // 生成唯一文件名
            String extension = originalFilename.substring(originalFilename.lastIndexOf("."));
            String fileName = UUID.randomUUID().toString() + extension;

            // 定义上传路径
            String uploadDir = "D:/ihavc/uploads/liveroom/covers";
            Path uploadPath = Paths.get(uploadDir);
            
            // 创建目录（如果不存在）
            if (!Files.exists(uploadPath))
            {
                Files.createDirectories(uploadPath);
            }

            // 保存文件
            Path filePath = uploadPath.resolve(fileName);
            Files.write(filePath, file.getBytes());

            // 返回访问URL
            return "/uploads/liveroom/covers/" + fileName;
        }
        catch (IOException e)
        {
            throw new RuntimeException("文件上传失败: " + e.getMessage());
        }
    }

    @Override
    public String uploadAndUpdateCover(Long id, MultipartFile file)
    {
        // 先上传新文件
        String newCoverUrl = uploadCover(file);
        
        // 更新数据库中的封面URL
        SysOpenLiveroom liveroom = new SysOpenLiveroom();
        liveroom.setId(id);
        liveroom.setCoverUrl(newCoverUrl);
        sysOpenLiveroomMapper.updateSysOpenLiveroom(liveroom);
        
        return newCoverUrl;
    }

    @Override
    public void deleteCover(String coverUrl)
    {
        if (coverUrl != null && !coverUrl.isEmpty())
        {
            try
            {
                // 从URL提取文件名
                String fileName = coverUrl.substring(coverUrl.lastIndexOf("/") + 1);
                String filePath = "D:/ihavc/uploads/liveroom/covers/" + fileName;
                File file = new File(filePath);
                if (file.exists())
                {
                    file.delete();
                }
            }
            catch (Exception e)
            {
                // 删除失败不影响主要业务流程
                System.err.println("删除封面文件失败: " + e.getMessage());
            }
        }
    }


    
    @Override
    public List<SysOpenliveTeacher> selectTeachersByLiveRoomId(Long id)
    {
        return sysOpenliveTeacherMapper.selectTeachersByLiveRoomId(id);
    }
    
    @Override
    public List<SysOpenLiveTeacherDetailVo> selectTeacherDetailsByLiveRoomId(Long id)
    {
        return sysOpenliveTeacherMapper.selectTeacherDetailsByLiveRoomId(id);
    }

    @Override
    public int assignTeacher(SysOpenliveTeacher teacher)
    {
        // 设置创建时间和更新时间
        teacher.setCreateTime(DateUtils.getNowDate());
        teacher.setUpdateTime(DateUtils.getNowDate());
        
        // 调用Mapper插入关联记录
        return sysOpenliveTeacherMapper.assignTeacher(teacher);
    }

    @Override
    public int removeTeacher(Integer openLiveId, Integer teacherId)
    {
        // 调用Mapper删除关联记录
        return sysOpenliveTeacherMapper.removeTeacher(openLiveId, teacherId);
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
