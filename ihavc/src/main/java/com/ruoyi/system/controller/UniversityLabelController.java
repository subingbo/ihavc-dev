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
import com.ruoyi.system.domain.UniversityLabel;
import com.ruoyi.system.service.IUniversityLabelService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 关联院校和标签Controller
 * 
 * @author subingbo
 * @date 2025-10-20
 */
@Api(tags = "关联院校和标签管理")
@RestController
@RequestMapping("/system/label")
public class UniversityLabelController extends BaseController
{
    @Autowired
    private IUniversityLabelService universityLabelService;

    /**
     * 查询关联院校和标签列表
     */
    @ApiOperation("查询关联院校和标签列表")
    @PreAuthorize("@ss.hasPermi('system:label:list')")
    @GetMapping("/list")
    public TableDataInfo list(UniversityLabel universityLabel)
    {
        startPage();
        List<UniversityLabel> list = universityLabelService.selectUniversityLabelList(universityLabel);
        return getDataTable(list);
    }

    /**
     * 导出关联院校和标签列表
     */
    @ApiOperation("导出关联院校和标签列表")
    @PreAuthorize("@ss.hasPermi('system:label:export')")
    @Log(title = "关联院校和标签", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, UniversityLabel universityLabel)
    {
        List<UniversityLabel> list = universityLabelService.selectUniversityLabelList(universityLabel);
        ExcelUtil<UniversityLabel> util = new ExcelUtil<UniversityLabel>(UniversityLabel.class);
        util.exportExcel(response, list, "关联院校和标签数据");
    }

    /**
     * 获取关联院校和标签详细信息
     */
    @ApiOperation("获取关联院校和标签详细信息")
    @PreAuthorize("@ss.hasPermi('system:label:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(universityLabelService.selectUniversityLabelById(id));
    }

    /**
     * 新增关联院校和标签
     */
    @ApiOperation("新增关联院校和标签")
    @PreAuthorize("@ss.hasPermi('system:label:add')")
    @Log(title = "关联院校和标签", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody UniversityLabel universityLabel)
    {
        return toAjax(universityLabelService.insertUniversityLabel(universityLabel));
    }

    /**
     * 修改关联院校和标签
     */
    @ApiOperation("修改关联院校和标签")
    @PreAuthorize("@ss.hasPermi('system:label:edit')")
    @Log(title = "关联院校和标签", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody UniversityLabel universityLabel)
    {
        return toAjax(universityLabelService.updateUniversityLabel(universityLabel));
    }

    /**
     * 删除关联院校和标签
     */
    @ApiOperation("删除关联院校和标签")
    @PreAuthorize("@ss.hasPermi('system:label:remove')")
    @Log(title = "关联院校和标签", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(universityLabelService.deleteUniversityLabelByIds(ids));
    }
}
