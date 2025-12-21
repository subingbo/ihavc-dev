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
import com.ruoyi.system.domain.SysMiddleSchool;
import com.ruoyi.system.service.ISysMiddleSchoolService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 中学信息Controller
 * 
 * @author ruoyi
 * @date 2025-12-21
 */
@Api(tags = "中学信息管理")
@RestController
@RequestMapping("/system/school")
public class SysMiddleSchoolController extends BaseController
{
    @Autowired
    private ISysMiddleSchoolService sysMiddleSchoolService;

    /**
     * 查询中学信息列表
     */
    @ApiOperation("查询中学信息列表")
    @PreAuthorize("@ss.hasPermi('system:school:list')")
    @GetMapping("/list")
    public TableDataInfo list(SysMiddleSchool sysMiddleSchool)
    {
        startPage();
        List<SysMiddleSchool> list = sysMiddleSchoolService.selectSysMiddleSchoolList(sysMiddleSchool);
        return getDataTable(list);
    }

    /**
     * 导出中学信息列表
     */
    @ApiOperation("导出中学信息列表")
    @PreAuthorize("@ss.hasPermi('system:school:export')")
    @Log(title = "中学信息", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, SysMiddleSchool sysMiddleSchool)
    {
        List<SysMiddleSchool> list = sysMiddleSchoolService.selectSysMiddleSchoolList(sysMiddleSchool);
        ExcelUtil<SysMiddleSchool> util = new ExcelUtil<SysMiddleSchool>(SysMiddleSchool.class);
        util.exportExcel(response, list, "中学信息数据");
    }

    /**
     * 获取中学信息详细信息
     */
    @ApiOperation("获取中学信息详细信息")
    @PreAuthorize("@ss.hasPermi('system:school:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(sysMiddleSchoolService.selectSysMiddleSchoolById(id));
    }

    /**
     * 新增中学信息
     */
    @ApiOperation("新增中学信息")
    @PreAuthorize("@ss.hasPermi('system:school:add')")
    @Log(title = "中学信息", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody SysMiddleSchool sysMiddleSchool)
    {
        return toAjax(sysMiddleSchoolService.insertSysMiddleSchool(sysMiddleSchool));
    }

    /**
     * 修改中学信息
     */
    @ApiOperation("修改中学信息")
    @PreAuthorize("@ss.hasPermi('system:school:edit')")
    @Log(title = "中学信息", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody SysMiddleSchool sysMiddleSchool)
    {
        return toAjax(sysMiddleSchoolService.updateSysMiddleSchool(sysMiddleSchool));
    }

    /**
     * 删除中学信息
     */
    @ApiOperation("删除中学信息")
    @PreAuthorize("@ss.hasPermi('system:school:remove')")
    @Log(title = "中学信息", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(sysMiddleSchoolService.deleteSysMiddleSchoolByIds(ids));
    }
}
