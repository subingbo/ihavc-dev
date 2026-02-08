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
import com.ruoyi.system.domain.SysOpenliveTeacher;
import com.ruoyi.system.service.ISysOpenliveTeacherService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 开放日直播间和老师的关联表Controller
 * 
 * @author ruoyi
 * @date 2026-02-08
 */
@Api(tags = "开放日直播间和老师的关联表管理")
@RestController
@RequestMapping("/system/open/live/teacher")
public class SysOpenliveTeacherController extends BaseController
{
    @Autowired
    private ISysOpenliveTeacherService sysOpenliveTeacherService;

    /**
     * 查询开放日直播间和老师的关联表列表
     */
    @ApiOperation("查询开放日直播间和老师的关联表列表")
    @PreAuthorize("@ss.hasPermi('system:teacher:list')")
    @GetMapping("/list")
    public TableDataInfo list(SysOpenliveTeacher sysOpenliveTeacher)
    {
        startPage();
        List<SysOpenliveTeacher> list = sysOpenliveTeacherService.selectSysOpenliveTeacherList(sysOpenliveTeacher);
        return getDataTable(list);
    }

    /**
     * 导出开放日直播间和老师的关联表列表
     */
    @ApiOperation("导出开放日直播间和老师的关联表列表")
    @PreAuthorize("@ss.hasPermi('system:teacher:export')")
    @Log(title = "开放日直播间和老师的关联表", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, SysOpenliveTeacher sysOpenliveTeacher)
    {
        List<SysOpenliveTeacher> list = sysOpenliveTeacherService.selectSysOpenliveTeacherList(sysOpenliveTeacher);
        ExcelUtil<SysOpenliveTeacher> util = new ExcelUtil<SysOpenliveTeacher>(SysOpenliveTeacher.class);
        util.exportExcel(response, list, "开放日直播间和老师的关联表数据");
    }

    /**
     * 获取开放日直播间和老师的关联表详细信息
     */
    @ApiOperation("获取开放日直播间和老师的关联表详细信息")
    @PreAuthorize("@ss.hasPermi('system:teacher:query')")
    @GetMapping(value = "/{openLiveId}")
    public AjaxResult getInfo(@PathVariable("openLiveId") Long openLiveId)
    {
        return success(sysOpenliveTeacherService.selectSysOpenliveTeacherByOpenLiveId(openLiveId));
    }

    /**
     * 新增开放日直播间和老师的关联表
     */
    @ApiOperation("新增开放日直播间和老师的关联表")
    @PreAuthorize("@ss.hasPermi('system:teacher:add')")
    @Log(title = "开放日直播间和老师的关联表", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody SysOpenliveTeacher sysOpenliveTeacher)
    {
        return toAjax(sysOpenliveTeacherService.insertSysOpenliveTeacher(sysOpenliveTeacher));
    }

    /**
     * 修改开放日直播间和老师的关联表
     */
    @ApiOperation("修改开放日直播间和老师的关联表")
    @PreAuthorize("@ss.hasPermi('system:teacher:edit')")
    @Log(title = "开放日直播间和老师的关联表", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody SysOpenliveTeacher sysOpenliveTeacher)
    {
        return toAjax(sysOpenliveTeacherService.updateSysOpenliveTeacher(sysOpenliveTeacher));
    }

    /**
     * 删除开放日直播间和老师的关联表
     */
    @ApiOperation("删除开放日直播间和老师的关联表")
    @PreAuthorize("@ss.hasPermi('system:teacher:remove')")
    @Log(title = "开放日直播间和老师的关联表", businessType = BusinessType.DELETE)
	@DeleteMapping("/{openLiveIds}")
    public AjaxResult remove(@PathVariable Long[] openLiveIds)
    {
        return toAjax(sysOpenliveTeacherService.deleteSysOpenliveTeacherByOpenLiveIds(openLiveIds));
    }
}
