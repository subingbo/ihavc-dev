package com.ruoyi.system.controller;

import java.util.List;
import javax.servlet.http.HttpServletResponse;

import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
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
    public AjaxResult add(@RequestBody SysOpenLiveroom sysOpenLiveroom)
    {
        return toAjax(sysOpenLiveroomService.insertSysOpenLiveroom(sysOpenLiveroom));
    }

    /**
     * 修改开放日直播间
     */
    @ApiOperation("修改开放日直播间")
    @PreAuthorize("@ss.hasPermi('system:liveRoom:edit')")
    @Log(title = "开放日直播间", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody SysOpenLiveroom sysOpenLiveroom)
    {
        return toAjax(sysOpenLiveroomService.updateSysOpenLiveroom(sysOpenLiveroom));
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
}
