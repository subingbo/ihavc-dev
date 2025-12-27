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
import com.ruoyi.system.domain.SysUniversityLectureStatus;
import com.ruoyi.system.service.ISysUniversityLectureStatusService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 院校报名中学宣讲会的状态表Controller
 * 
 * @author ruoyi
 * @date 2025-12-27
 */
@Api(tags = "院校报名中学宣讲会的状态表管理")
@RestController
@RequestMapping("/system/status")
public class SysUniversityLectureStatusController extends BaseController
{
    @Autowired
    private ISysUniversityLectureStatusService sysUniversityLectureStatusService;

    /**
     * 查询院校报名中学宣讲会的状态表列表
     */
    @ApiOperation("查询院校报名中学宣讲会的状态表列表")
    @PreAuthorize("@ss.hasPermi('system:status:list')")
    @GetMapping("/list")
    public TableDataInfo list(SysUniversityLectureStatus sysUniversityLectureStatus)
    {
        startPage();
        List<SysUniversityLectureStatus> list = sysUniversityLectureStatusService.selectSysUniversityLectureStatusList(sysUniversityLectureStatus);
        return getDataTable(list);
    }

    /**
     * 导出院校报名中学宣讲会的状态表列表
     */
    @ApiOperation("导出院校报名中学宣讲会的状态表列表")
    @PreAuthorize("@ss.hasPermi('system:status:export')")
    @Log(title = "院校报名中学宣讲会的状态表", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, SysUniversityLectureStatus sysUniversityLectureStatus)
    {
        List<SysUniversityLectureStatus> list = sysUniversityLectureStatusService.selectSysUniversityLectureStatusList(sysUniversityLectureStatus);
        ExcelUtil<SysUniversityLectureStatus> util = new ExcelUtil<SysUniversityLectureStatus>(SysUniversityLectureStatus.class);
        util.exportExcel(response, list, "院校报名中学宣讲会的状态表数据");
    }

    /**
     * 获取院校报名中学宣讲会的状态表详细信息
     */
    @ApiOperation("获取院校报名中学宣讲会的状态表详细信息")
    @PreAuthorize("@ss.hasPermi('system:status:query')")
    @GetMapping(value = "/{universityId}")
    public AjaxResult getInfo(@PathVariable("universityId") Long universityId)
    {
        return success(sysUniversityLectureStatusService.selectSysUniversityLectureStatusByUniversityId(universityId));
    }

    /**
     * 新增院校报名中学宣讲会的状态表
     */
    @ApiOperation("新增院校报名中学宣讲会的状态表")
    @PreAuthorize("@ss.hasPermi('system:status:add')")
    @Log(title = "院校报名中学宣讲会的状态表", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody SysUniversityLectureStatus sysUniversityLectureStatus)
    {
        return toAjax(sysUniversityLectureStatusService.insertSysUniversityLectureStatus(sysUniversityLectureStatus));
    }

    /**
     * 修改院校报名中学宣讲会的状态表
     */
    @ApiOperation("修改院校报名中学宣讲会的状态表")
    @PreAuthorize("@ss.hasPermi('system:status:edit')")
    @Log(title = "院校报名中学宣讲会的状态表", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody SysUniversityLectureStatus sysUniversityLectureStatus)
    {
        return toAjax(sysUniversityLectureStatusService.updateSysUniversityLectureStatus(sysUniversityLectureStatus));
    }

    /**
     * 删除院校报名中学宣讲会的状态表
     */
    @ApiOperation("删除院校报名中学宣讲会的状态表")
    @PreAuthorize("@ss.hasPermi('system:status:remove')")
    @Log(title = "院校报名中学宣讲会的状态表", businessType = BusinessType.DELETE)
	@DeleteMapping("/{universityIds}")
    public AjaxResult remove(@PathVariable Long[] universityIds)
    {
        return toAjax(sysUniversityLectureStatusService.deleteSysUniversityLectureStatusByUniversityIds(universityIds));
    }
}
