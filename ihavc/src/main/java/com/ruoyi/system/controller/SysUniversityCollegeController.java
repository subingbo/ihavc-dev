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
import com.ruoyi.system.domain.SysUniversityCollege;
import com.ruoyi.system.service.ISysUniversityCollegeService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 关联院校与学院Controller
 * 
 * @author subingbo
 * @date 2025-10-20
 */
@Api(tags = "关联院校与学院管理")
@RestController
@RequestMapping("/system/college")
public class SysUniversityCollegeController extends BaseController
{
    @Autowired
    private ISysUniversityCollegeService sysUniversityCollegeService;

    /**
     * 查询关联院校与学院列表
     */
    @ApiOperation("查询关联院校与学院列表")
    @PreAuthorize("@ss.hasPermi('system:college:list')")
    @GetMapping("/list")
    public TableDataInfo list(SysUniversityCollege sysUniversityCollege)
    {
        startPage();
        List<SysUniversityCollege> list = sysUniversityCollegeService.selectSysUniversityCollegeList(sysUniversityCollege);
        return getDataTable(list);
    }

    /**
     * 导出关联院校与学院列表
     */
    @ApiOperation("导出关联院校与学院列表")
    @PreAuthorize("@ss.hasPermi('system:college:export')")
    @Log(title = "关联院校与学院", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, SysUniversityCollege sysUniversityCollege)
    {
        List<SysUniversityCollege> list = sysUniversityCollegeService.selectSysUniversityCollegeList(sysUniversityCollege);
        ExcelUtil<SysUniversityCollege> util = new ExcelUtil<SysUniversityCollege>(SysUniversityCollege.class);
        util.exportExcel(response, list, "关联院校与学院数据");
    }

    /**
     * 获取关联院校与学院详细信息
     */
    @ApiOperation("获取关联院校与学院详细信息")
    @PreAuthorize("@ss.hasPermi('system:college:query')")
    @GetMapping(value = "/{collegeId}")
    public AjaxResult getInfo(@PathVariable("collegeId") Long collegeId)
    {
        return success(sysUniversityCollegeService.selectSysUniversityCollegeByCollegeId(collegeId));
    }

    /**
     * 新增关联院校与学院
     */
    @ApiOperation("新增关联院校与学院")
    @PreAuthorize("@ss.hasPermi('system:college:add')")
    @Log(title = "关联院校与学院", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody SysUniversityCollege sysUniversityCollege)
    {
        return toAjax(sysUniversityCollegeService.insertSysUniversityCollege(sysUniversityCollege));
    }

    /**
     * 修改关联院校与学院
     */
    @ApiOperation("修改关联院校与学院")
    @PreAuthorize("@ss.hasPermi('system:college:edit')")
    @Log(title = "关联院校与学院", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody SysUniversityCollege sysUniversityCollege)
    {
        return toAjax(sysUniversityCollegeService.updateSysUniversityCollege(sysUniversityCollege));
    }

    /**
     * 删除关联院校与学院
     */
    @ApiOperation("删除关联院校与学院")
    @PreAuthorize("@ss.hasPermi('system:college:remove')")
    @Log(title = "关联院校与学院", businessType = BusinessType.DELETE)
	@DeleteMapping("/{collegeIds}")
    public AjaxResult remove(@PathVariable Long[] collegeIds)
    {
        return toAjax(sysUniversityCollegeService.deleteSysUniversityCollegeByCollegeIds(collegeIds));
    }
}
