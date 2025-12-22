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
import com.ruoyi.system.domain.SysLiveTeacher;
import com.ruoyi.system.service.ISysLiveTeacherService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 宣讲会直播间和院校老师的关联表Controller
 * 
 * @author ruoyi
 * @date 2025-12-22
 */
@Api(tags = "宣讲会直播间和院校老师的关联表管理")
@RestController
@RequestMapping("/system/liveteacher")
public class SysLiveTeacherController extends BaseController
{
    @Autowired
    private ISysLiveTeacherService sysLiveTeacherService;

    /**
     * 查询宣讲会直播间和院校老师的关联表列表
     */
    @ApiOperation("查询宣讲会直播间和院校老师的关联表列表")
    @PreAuthorize("@ss.hasPermi('system:teacher:list')")
    @GetMapping("/list")
    public TableDataInfo list(SysLiveTeacher sysLiveTeacher)
    {
        startPage();
        List<SysLiveTeacher> list = sysLiveTeacherService.selectSysLiveTeacherList(sysLiveTeacher);
        return getDataTable(list);
    }

    /**
     * 导出宣讲会直播间和院校老师的关联表列表
     */
    @ApiOperation("导出宣讲会直播间和院校老师的关联表列表")
    @PreAuthorize("@ss.hasPermi('system:teacher:export')")
    @Log(title = "宣讲会直播间和院校老师的关联表", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, SysLiveTeacher sysLiveTeacher)
    {
        List<SysLiveTeacher> list = sysLiveTeacherService.selectSysLiveTeacherList(sysLiveTeacher);
        ExcelUtil<SysLiveTeacher> util = new ExcelUtil<SysLiveTeacher>(SysLiveTeacher.class);
        util.exportExcel(response, list, "宣讲会直播间和院校老师的关联表数据");
    }

    /**
     * 获取宣讲会直播间和院校老师的关联表详细信息
     */
    @ApiOperation("获取宣讲会直播间和院校老师的关联表详细信息")
    @PreAuthorize("@ss.hasPermi('system:teacher:query')")
    @GetMapping(value = "/{liveId}")
    public AjaxResult getInfo(@PathVariable("liveId") Long liveId)
    {
        return success(sysLiveTeacherService.selectSysLiveTeacherByLiveId(liveId));
    }

    /**
     * 新增宣讲会直播间和院校老师的关联表
     */
    @ApiOperation("新增宣讲会直播间和院校老师的关联表")
    @PreAuthorize("@ss.hasPermi('system:teacher:add')")
    @Log(title = "宣讲会直播间和院校老师的关联表", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody SysLiveTeacher sysLiveTeacher)
    {
        return toAjax(sysLiveTeacherService.insertSysLiveTeacher(sysLiveTeacher));
    }

    /**
     * 修改宣讲会直播间和院校老师的关联表
     */
    @ApiOperation("修改宣讲会直播间和院校老师的关联表")
    @PreAuthorize("@ss.hasPermi('system:teacher:edit')")
    @Log(title = "宣讲会直播间和院校老师的关联表", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody SysLiveTeacher sysLiveTeacher)
    {
        return toAjax(sysLiveTeacherService.updateSysLiveTeacher(sysLiveTeacher));
    }

    /**
     * 删除宣讲会直播间和院校老师的关联表
     */
    @ApiOperation("删除宣讲会直播间和院校老师的关联表")
    @PreAuthorize("@ss.hasPermi('system:teacher:remove')")
    @Log(title = "宣讲会直播间和院校老师的关联表", businessType = BusinessType.DELETE)
	@DeleteMapping("/{liveIds}")
    public AjaxResult remove(@PathVariable Long[] liveIds)
    {
        return toAjax(sysLiveTeacherService.deleteSysLiveTeacherByLiveIds(liveIds));
    }
}
