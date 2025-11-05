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
import com.ruoyi.system.domain.UniversityCharacteristics;
import com.ruoyi.system.service.IUniversityCharacteristicsService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 特色和院校关联Controller
 * 
 * @author subingbo
 * @date 2025-11-05
 */
@Api(tags = "特色和院校关联管理")
@RestController
@RequestMapping("/system/universityCharacteristics")
public class UniversityCharacteristicsController extends BaseController
{
    @Autowired
    private IUniversityCharacteristicsService universityCharacteristicsService;

    /**
     * 查询特色和院校关联列表
     */
    @ApiOperation("查询特色和院校关联列表")
    @PreAuthorize("@ss.hasPermi('system:characteristics:list')")
    @GetMapping("/list")
    public TableDataInfo list(UniversityCharacteristics universityCharacteristics)
    {
        startPage();
        List<UniversityCharacteristics> list = universityCharacteristicsService.selectUniversityCharacteristicsList(universityCharacteristics);
        return getDataTable(list);
    }

    /**
     * 导出特色和院校关联列表
     */
    @ApiOperation("导出特色和院校关联列表")
    @PreAuthorize("@ss.hasPermi('system:characteristics:export')")
    @Log(title = "特色和院校关联", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, UniversityCharacteristics universityCharacteristics)
    {
        List<UniversityCharacteristics> list = universityCharacteristicsService.selectUniversityCharacteristicsList(universityCharacteristics);
        ExcelUtil<UniversityCharacteristics> util = new ExcelUtil<UniversityCharacteristics>(UniversityCharacteristics.class);
        util.exportExcel(response, list, "特色和院校关联数据");
    }

    /**
     * 获取特色和院校关联详细信息
     */
    @ApiOperation("获取特色和院校关联详细信息")
    @PreAuthorize("@ss.hasPermi('system:characteristics:query')")
    @GetMapping(value = "/{characteristicsId}")
    public AjaxResult getInfo(@PathVariable("characteristicsId") Long characteristicsId)
    {
        return success(universityCharacteristicsService.selectUniversityCharacteristicsByCharacteristicsId(characteristicsId));
    }

    /**
     * 新增特色和院校关联
     */
    @ApiOperation("新增特色和院校关联")
    @PreAuthorize("@ss.hasPermi('system:characteristics:add')")
    @Log(title = "特色和院校关联", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody UniversityCharacteristics universityCharacteristics)
    {
        return toAjax(universityCharacteristicsService.insertUniversityCharacteristics(universityCharacteristics));
    }

    /**
     * 修改特色和院校关联
     */
    @ApiOperation("修改特色和院校关联")
    @PreAuthorize("@ss.hasPermi('system:characteristics:edit')")
    @Log(title = "特色和院校关联", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody UniversityCharacteristics universityCharacteristics)
    {
        return toAjax(universityCharacteristicsService.updateUniversityCharacteristics(universityCharacteristics));
    }

    /**
     * 删除特色和院校关联
     */
    @ApiOperation("删除特色和院校关联")
    @PreAuthorize("@ss.hasPermi('system:characteristics:remove')")
    @Log(title = "特色和院校关联", businessType = BusinessType.DELETE)
	@DeleteMapping("/{characteristicsIds}")
    public AjaxResult remove(@PathVariable Long[] characteristicsIds)
    {
        return toAjax(universityCharacteristicsService.deleteUniversityCharacteristicsByCharacteristicsIds(characteristicsIds));
    }
}
