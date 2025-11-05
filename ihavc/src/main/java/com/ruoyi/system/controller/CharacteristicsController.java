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
import com.ruoyi.system.domain.Characteristics;
import com.ruoyi.system.service.ICharacteristicsService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 特色信息Controller
 * 
 * @author ruoyi
 * @date 2025-11-05
 */
@Api(tags = "特色信息管理")
@RestController
@RequestMapping("/system/characteristics")
public class CharacteristicsController extends BaseController
{
    @Autowired
    private ICharacteristicsService characteristicsService;

    /**
     * 查询特色信息列表
     */
    @ApiOperation("查询特色信息列表")
    @PreAuthorize("@ss.hasPermi('system:characteristics:list')")
    @GetMapping("/list")
    public TableDataInfo list(Characteristics characteristics)
    {
        startPage();
        List<Characteristics> list = characteristicsService.selectCharacteristicsList(characteristics);
        return getDataTable(list);
    }

    /**
     * 导出特色信息列表
     */
    @ApiOperation("导出特色信息列表")
    @PreAuthorize("@ss.hasPermi('system:characteristics:export')")
    @Log(title = "特色信息", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, Characteristics characteristics)
    {
        List<Characteristics> list = characteristicsService.selectCharacteristicsList(characteristics);
        ExcelUtil<Characteristics> util = new ExcelUtil<Characteristics>(Characteristics.class);
        util.exportExcel(response, list, "特色信息数据");
    }

    /**
     * 获取特色信息详细信息
     */
    @ApiOperation("获取特色信息详细信息")
    @PreAuthorize("@ss.hasPermi('system:characteristics:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(characteristicsService.selectCharacteristicsById(id));
    }

    /**
     * 新增特色信息
     */
    @ApiOperation("新增特色信息")
    @PreAuthorize("@ss.hasPermi('system:characteristics:add')")
    @Log(title = "特色信息", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody Characteristics characteristics)
    {
        return toAjax(characteristicsService.insertCharacteristics(characteristics));
    }

    /**
     * 修改特色信息
     */
    @ApiOperation("修改特色信息")
    @PreAuthorize("@ss.hasPermi('system:characteristics:edit')")
    @Log(title = "特色信息", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody Characteristics characteristics)
    {
        return toAjax(characteristicsService.updateCharacteristics(characteristics));
    }

    /**
     * 删除特色信息
     */
    @ApiOperation("删除特色信息")
    @PreAuthorize("@ss.hasPermi('system:characteristics:remove')")
    @Log(title = "特色信息", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(characteristicsService.deleteCharacteristicsByIds(ids));
    }
}
