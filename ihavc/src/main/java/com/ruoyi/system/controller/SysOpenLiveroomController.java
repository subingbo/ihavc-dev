package com.ruoyi.system.controller;

import java.util.List;
import javax.servlet.http.HttpServletResponse;

import com.ruoyi.system.domain.SysOpenliveTeacher;
import com.ruoyi.system.domain.vo.SysOpenLiveTeacherDetailVo;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import com.alibaba.fastjson2.JSON;
import com.ruoyi.common.annotation.Log;
import com.ruoyi.common.core.controller.BaseController;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.common.enums.BusinessType;
import com.ruoyi.system.domain.SysOpenLiveroom;
import com.ruoyi.system.service.ISysOpenLiveroomService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 开放日直播间Controller
 * 
 * @author ruoyi
 * @date 2026-02-08
 */
@Api(tags = "开放日直播间管理")
@RestController
@RequestMapping("/system/liveRoom")
public class SysOpenLiveroomController extends BaseController
{
    @Autowired
    private ISysOpenLiveroomService sysOpenLiveroomService;

    /**
     * 查询开放日直播间列表
     */
    @ApiOperation("查询开放日直播间列表")
    @PreAuthorize("@ss.hasPermi('system:liveRoom:list')")
    @GetMapping("/list")
    public TableDataInfo list(SysOpenLiveroom sysOpenLiveroom)
    {
        startPage();
        List<SysOpenLiveroom> list = sysOpenLiveroomService.selectSysOpenLiveroomList(sysOpenLiveroom);
        return getDataTable(list);
    }

    /**
     * 导出开放日直播间列表
     */
    @ApiOperation("导出开放日直播间列表")
    @PreAuthorize("@ss.hasPermi('system:liveRoom:export')")
    @Log(title = "开放日直播间", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, SysOpenLiveroom sysOpenLiveroom)
    {
        List<SysOpenLiveroom> list = sysOpenLiveroomService.selectSysOpenLiveroomList(sysOpenLiveroom);
        ExcelUtil<SysOpenLiveroom> util = new ExcelUtil<SysOpenLiveroom>(SysOpenLiveroom.class);
        util.exportExcel(response, list, "开放日直播间数据");
    }

    /**
     * 获取开放日直播间详细信息
     */
    @ApiOperation("获取开放日直播间详细信息")
    @PreAuthorize("@ss.hasPermi('system:liveRoom:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(sysOpenLiveroomService.selectSysOpenLiveroomById(id));
    }

    /**
     * 新增开放日直播间
     */
    @ApiOperation("新增开放日直播间")
    @PreAuthorize("@ss.hasPermi('system:liveRoom:add')")
    @Log(title = "开放日直播间", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestParam(value = "data", required = false) String data,
                          @RequestParam(value = "file", required = false) MultipartFile file)
    {
        try
        {
            // 解析JSON数据
            if (data == null || data.trim().isEmpty())
            {
                return error("请求数据不能为空");
            }
            
            SysOpenLiveroom sysOpenLiveroom = JSON.parseObject(data, SysOpenLiveroom.class);
            
            // 数据验证：至少需要学院ID或直播标题
            if (sysOpenLiveroom.getCollegeId() == null && 
                (sysOpenLiveroom.getTitle() == null || sysOpenLiveroom.getTitle().trim().isEmpty()))
            {
                return error("学院ID和直播标题至少需要填写一个");
            }
            
            // 如果有封面文件,先上传
            if (file != null && !file.isEmpty())
            {
                String coverUrl = sysOpenLiveroomService.uploadCover(file);
                sysOpenLiveroom.setCoverUrl(coverUrl);
            }
            
            int result = sysOpenLiveroomService.insertSysOpenLiveroom(sysOpenLiveroom);
            if (result > 0)
            {
                AjaxResult ajax = AjaxResult.success("新增成功");
                ajax.put("roomId", sysOpenLiveroom.getId());
                if (sysOpenLiveroom.getCoverUrl() != null)
                {
                    ajax.put("coverUrl", sysOpenLiveroom.getCoverUrl());
                }
                return ajax;
            }
            else
            {
                // 如果插入失败,删除已上传的封面
                if (sysOpenLiveroom.getCoverUrl() != null)
                {
                    sysOpenLiveroomService.deleteCover(sysOpenLiveroom.getCoverUrl());
                }
                return error("新增失败");
            }
        }
        catch (Exception e)
        {
            return error("新增失败: " + e.getMessage());
        }
    }

    /**
     * 修改开放日直播间
     */
    @ApiOperation("修改开放日直播间")
    @PreAuthorize("@ss.hasPermi('system:liveRoom:edit')")
    @Log(title = "开放日直播间", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestParam(value = "data", required = false) String data,
                           @RequestParam(value = "file", required = false) MultipartFile file)
    {
        try
        {
            // 解析JSON数据
            if (data == null || data.trim().isEmpty())
            {
                return error("请求数据不能为空");
            }
            
            SysOpenLiveroom sysOpenLiveroom = JSON.parseObject(data, SysOpenLiveroom.class);
            
            // 数据验证
            if (sysOpenLiveroom.getId() == null)
            {
                return error("直播间ID不能为空");
            }
            
            // 如果有新的封面文件,先上传
            if (file != null && !file.isEmpty())
            {
                String coverUrl = sysOpenLiveroomService.uploadAndUpdateCover(sysOpenLiveroom.getId(), file);
                sysOpenLiveroom.setCoverUrl(coverUrl);
            }
            
            int result = sysOpenLiveroomService.updateSysOpenLiveroom(sysOpenLiveroom);
            if (result > 0)
            {
                AjaxResult ajax = AjaxResult.success("修改成功");
                if (sysOpenLiveroom.getCoverUrl() != null)
                {
                    ajax.put("coverUrl", sysOpenLiveroom.getCoverUrl());
                }
                return ajax;
            }
            else
            {
                return error("修改失败");
            }
        }
        catch (Exception e)
        {
            return error("修改失败: " + e.getMessage());
        }
    }

    /**
     * 上传/更新直播间封面
     */
    @ApiOperation("上传/更新直播间封面")
    @PreAuthorize("@ss.hasPermi('system:liveRoom:edit')")
    @Log(title = "直播间封面", businessType = BusinessType.UPDATE)
    @PostMapping("/uploadCover/{id}")
    public AjaxResult uploadCover(@PathVariable Long id, @RequestParam("file") MultipartFile file)
    {
        try
        {
            String coverUrl = sysOpenLiveroomService.uploadAndUpdateCover(id, file);
            AjaxResult ajax = AjaxResult.success("封面上传成功");
            ajax.put("coverUrl", coverUrl);
            return ajax;
        }
        catch (Exception e)
        {
            return error("封面上传失败: " + e.getMessage());
        }
    }

    /**
     * 删除开放日直播间
     */
    @ApiOperation("删除开放日直播间")
    @PreAuthorize("@ss.hasPermi('system:liveRoom:remove')")
    @Log(title = "开放日直播间", businessType = BusinessType.DELETE)
    @DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(sysOpenLiveroomService.deleteSysOpenLiveroomByIds(ids));
    }

    /**
     * 查询直播间关联的老师详细信息列表
     */
    @ApiOperation("查询直播间关联的老师详细信息列表")
    @PreAuthorize("@ss.hasPermi('system:liveRoom:list')")
    @GetMapping("/{id}/teachers/detail")
    public TableDataInfo getTeacherDetailsByLiveRoomId(@PathVariable("id") Long id)
    {
        startPage();
        List<SysOpenLiveTeacherDetailVo> list = sysOpenLiveroomService.selectTeacherDetailsByLiveRoomId(id);
        return getDataTable(list);
    }
    
    /**
     * 查询直播间关联的老师列表（仅关联信息）
     */
    @ApiOperation("查询直播间关联的老师列表")
    @PreAuthorize("@ss.hasPermi('system:liveRoom:list')")
    @GetMapping("/{id}/teachers")
    public TableDataInfo getTeachersByLiveRoomId(@PathVariable("id") Long id)
    {
        startPage();
        List<SysOpenliveTeacher> list = sysOpenLiveroomService.selectTeachersByLiveRoomId(id);
        return getDataTable(list);
    }

    /**
     * 为直播间分配老师
     */
    @ApiOperation("为直播间分配老师")
    @PreAuthorize("@ss.hasPermi('system:liveRoom:edit')")
    @Log(title = "直播间分配老师", businessType = BusinessType.INSERT)
    @PostMapping("/{id}/assignTeacher")
    public AjaxResult assignTeacher(@PathVariable("id") Long id, @RequestBody SysOpenliveTeacher teacher)
    {
        try
        {
            teacher.setOpenLiveId(id);
            int result = sysOpenLiveroomService.assignTeacher(teacher);
            if (result > 0)
            {
                return success("老师分配成功");
            }
            else
            {
                return error("老师分配失败");
            }
        }
        catch (Exception e)
        {
            return error("老师分配失败: " + e.getMessage());
        }
    }

    /**
     * 移除直播间关联的老师
     */
    @ApiOperation("移除直播间关联的老师")
    @PreAuthorize("@ss.hasPermi('system:liveRoom:edit')")
    @Log(title = "直播间移除老师", businessType = BusinessType.DELETE)
    @DeleteMapping("/{id}/removeTeacher/{teacherId}")
    public AjaxResult removeTeacher(@PathVariable("id") Long id, @PathVariable("teacherId") Long teacherId)
    {
        try
        {
            int result = sysOpenLiveroomService.removeTeacher(id.intValue(), teacherId.intValue());
            if (result > 0)
            {
                return success("老师移除成功");
            }
            else
            {
                return error("老师移除失败");
            }
        }
        catch (Exception e)
        {
            return error("老师移除失败: " + e.getMessage());
        }
    }
}
