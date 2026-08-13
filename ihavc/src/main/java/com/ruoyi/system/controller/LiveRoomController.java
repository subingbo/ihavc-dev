package com.ruoyi.system.controller;

import java.util.List;
import javax.servlet.http.HttpServletResponse;

import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import com.ruoyi.common.annotation.Log;
import com.ruoyi.common.core.controller.BaseController;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.common.enums.BusinessType;
import com.ruoyi.system.domain.LiveRoom;
import com.ruoyi.system.service.ILiveRoomService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 直播间信息Controller
 *
 * @author ruoyi
 * @date 2025-11-28
 */
@Api(tags = "直播间信息管理")
@RestController
@RequestMapping("/system/room")
public class LiveRoomController extends BaseController
{
    @Autowired
    private ILiveRoomService liveRoomService;

    @Autowired
    private com.ruoyi.system.service.impl.LiveStreamService liveStreamService;

    /**
     * 查询直播间信息列表
     */
    @ApiOperation("查询直播间信息列表")
    @GetMapping("/list")
    public TableDataInfo list(LiveRoom liveRoom)
    {
        startPage();
        List<LiveRoom> list = liveRoomService.selectLiveRoomList(liveRoom);
        liveStreamService.applyPlaybackUrls(list);
        return getDataTable(list);
    }

    /**
     * 导出直播间信息列表
     */
    @ApiOperation("导出直播间信息列表")
    @PreAuthorize("@ss.hasPermi('system:room:export')")
    @Log(title = "直播间信息", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, LiveRoom liveRoom)
    {
        List<LiveRoom> list = liveRoomService.selectLiveRoomList(liveRoom);
        ExcelUtil<LiveRoom> util = new ExcelUtil<LiveRoom>(LiveRoom.class);
        util.exportExcel(response, list, "直播间信息数据");
    }

    /**
     * 获取直播间信息详细信息
     */
    @ApiOperation("获取直播间信息详细信息")
    @PreAuthorize("@ss.hasPermi('system:room:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(liveRoomService.selectLiveRoomById(id));
    }

    /**
     * 新增直播间信息
     */
    @ApiOperation("新增直播间信息")
    @PreAuthorize("@ss.hasPermi('system:room:add')")
    @Log(title = "直播间信息", businessType = BusinessType.INSERT)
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
            
            LiveRoom liveRoom = com.alibaba.fastjson2.JSON.parseObject(data, LiveRoom.class);
            
            // 数据验证：至少需要院校ID或直播标题
            if (liveRoom.getUniversityId() == null && 
                (liveRoom.getTitle() == null || liveRoom.getTitle().trim().isEmpty()))
            {
                return error("院校ID和直播标题至少需要填写一个");
            }
            
            // 如果有封面文件,先上传
            if (file != null && !file.isEmpty())
            {
                String coverUrl = liveRoomService.uploadCover(file);
                liveRoom.setCoverUrl(coverUrl);
            }
            
            int result = liveRoomService.insertLiveRoom(liveRoom);
            if (result > 0)
            {
                AjaxResult ajax = AjaxResult.success("新增成功");
                ajax.put("roomId", liveRoom.getId());
                if (liveRoom.getCoverUrl() != null)
                {
                    ajax.put("coverUrl", liveRoom.getCoverUrl());
                }
                return ajax;
            }
            else
            {
                // 如果插入失败,删除已上传的封面
                if (liveRoom.getCoverUrl() != null)
                {
                    liveRoomService.deleteCover(liveRoom.getCoverUrl());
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
     * 修改直播间信息
     */
    @ApiOperation("修改直播间信息")
    @PreAuthorize("@ss.hasPermi('system:room:edit')")
    @Log(title = "直播间信息", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody LiveRoom liveRoom)
    {
        return toAjax(liveRoomService.updateLiveRoom(liveRoom));
    }

    /**
     * 上传/更新直播间封面
     */
    @ApiOperation("上传/更新直播间封面")
    @PreAuthorize("@ss.hasPermi('system:room:edit')")
    @Log(title = "直播间封面", businessType = BusinessType.UPDATE)
    @PostMapping("/uploadCover/{id}")
    public AjaxResult uploadCover(@PathVariable Long id, @RequestParam("file") MultipartFile file)
    {
        try
        {
            String coverUrl = liveRoomService.uploadAndUpdateCover(id, file);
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
     * 删除直播间信息
     */
    @ApiOperation("删除直播间信息")
    @PreAuthorize("@ss.hasPermi('system:room:remove')")
    @Log(title = "直播间信息", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(liveRoomService.deleteLiveRoomByIds(ids));
    }
}
