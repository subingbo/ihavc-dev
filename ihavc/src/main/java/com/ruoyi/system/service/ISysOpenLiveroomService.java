package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.SysOpenLiveroom;
import com.ruoyi.system.domain.SysOpenliveTeacher;
import com.ruoyi.system.domain.vo.SysOpenLiveTeacherDetailVo;
import org.springframework.web.multipart.MultipartFile;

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
     * 上传直播间封面
     * 
     * @param file 封面文件
     * @return 封面URL
     */
    public String uploadCover(MultipartFile file);

    /**
     * 上传并更新直播间封面
     * 
     * @param id 直播间ID
     * @param file 封面文件
     * @return 封面URL
     */
    public String uploadAndUpdateCover(Long id, MultipartFile file);

    /**
     * 删除封面文件
     * 
     * @param coverUrl 封面URL
     */
    public void deleteCover(String coverUrl);

    /**
     * 查询直播间关联的老师列表
     * 
     * @param id 直播间ID
     * @return 老师列表
     */
    public List<SysOpenliveTeacher> selectTeachersByLiveRoomId(Long id);
    
    /**
     * 查询直播间关联的老师详细信息列表
     * 
     * @param id 直播间ID
     * @return 老师详细信息列表
     */
    public List<SysOpenLiveTeacherDetailVo> selectTeacherDetailsByLiveRoomId(Long id);

    /**
     * 为直播间分配老师
     * 
     * @param teacher 老师关联信息
     * @return 结果
     */
    public int assignTeacher(SysOpenliveTeacher teacher);

    /**
     * 移除直播间关联的老师
     * 
     * @param openLiveId 开放日直播ID
     * @param teacherId 老师ID
     * @return 结果
     */
    public int removeTeacher(Integer openLiveId, Integer teacherId);

    /**
     * 删除开放日直播间信息
     * 
     * @param id 开放日直播间主键
     * @return 结果
     */
    public int deleteSysOpenLiveroomById(Long id);
}
