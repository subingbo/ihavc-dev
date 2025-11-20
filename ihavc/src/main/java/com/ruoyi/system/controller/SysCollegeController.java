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
import com.ruoyi.system.domain.SysCollege;
import com.ruoyi.system.service.ISysCollegeService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 学院信息Controller
 * 
 * @author ruoyi
 * @date 2025-11-14
 */
@Api(tags = "学院信息管理")
@RestController
@RequestMapping("/system/college")
public class SysCollegeController extends BaseController
{
    @Autowired
    private ISysCollegeService sysCollegeService;

    /**
     * 查询学院信息列表
     */
    @ApiOperation("查询学院信息列表")
    @PreAuthorize("@ss.hasPermi('system:college:list')")
    @GetMapping("/list")
    public TableDataInfo list(SysCollege sysCollege)
    {
        startPage();
        List<SysCollege> list = sysCollegeService.selectSysCollegeList(sysCollege);
        return getDataTable(list);
    }

    /**
     * 导出学院信息列表
     */
    @ApiOperation("导出学院信息列表")
    @PreAuthorize("@ss.hasPermi('system:college:export')")
    @Log(title = "学院信息", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, SysCollege sysCollege)
    {
        List<SysCollege> list = sysCollegeService.selectSysCollegeList(sysCollege);
        ExcelUtil<SysCollege> util = new ExcelUtil<SysCollege>(SysCollege.class);
        util.exportExcel(response, list, "学院信息数据");
    }

    /**
     * 获取学院信息详细信息
     */
    @ApiOperation("获取学院信息详细信息")
    @PreAuthorize("@ss.hasPermi('system:college:query')")
    @GetMapping(value = "/{collegeId}")
    public AjaxResult getInfo(@PathVariable("collegeId") Long collegeId)
    {
        return success(sysCollegeService.selectSysCollegeByCollegeId(collegeId));
    }

    /**
     * 新增学院信息
     */
    @ApiOperation("新增学院信息")
    @PreAuthorize("@ss.hasPermi('system:college:add')")
    @Log(title = "学院信息", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody SysCollege sysCollege)
    {
        return toAjax(sysCollegeService.insertSysCollege(sysCollege));
    }

    /**
     * 修改学院信息
     */
    @ApiOperation("修改学院信息")
    @PreAuthorize("@ss.hasPermi('system:college:edit')")
    @Log(title = "学院信息", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody SysCollege sysCollege)
    {
        return toAjax(sysCollegeService.updateSysCollege(sysCollege));
    }

    /**
     * 删除学院信息
     */
    @ApiOperation("删除学院信息")
    @PreAuthorize("@ss.hasPermi('system:college:remove')")
    @Log(title = "学院信息", businessType = BusinessType.DELETE)
	@DeleteMapping("/{collegeIds}")
    public AjaxResult remove(@PathVariable Long[] collegeIds)
    {
        return toAjax(sysCollegeService.deleteSysCollegeByCollegeIds(collegeIds));
    }
}
