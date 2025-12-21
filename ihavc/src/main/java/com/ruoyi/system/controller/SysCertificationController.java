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
import com.ruoyi.system.domain.SysCertification;
import com.ruoyi.system.service.ISysCertificationService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 认证资料Controller
 * 
 * @author ruoyi
 * @date 2025-12-21
 */
@Api(tags = "认证资料管理")
@RestController
@RequestMapping("/system/certification")
public class SysCertificationController extends BaseController
{
    @Autowired
    private ISysCertificationService sysCertificationService;

    /**
     * 查询认证资料列表
     */
    @ApiOperation("查询认证资料列表")
    @PreAuthorize("@ss.hasPermi('system:certification:list')")
    @GetMapping("/list")
    public TableDataInfo list(SysCertification sysCertification)
    {
        startPage();
        List<SysCertification> list = sysCertificationService.selectSysCertificationList(sysCertification);
        return getDataTable(list);
    }

    /**
     * 导出认证资料列表
     */
    @ApiOperation("导出认证资料列表")
    @PreAuthorize("@ss.hasPermi('system:certification:export')")
    @Log(title = "认证资料", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, SysCertification sysCertification)
    {
        List<SysCertification> list = sysCertificationService.selectSysCertificationList(sysCertification);
        ExcelUtil<SysCertification> util = new ExcelUtil<SysCertification>(SysCertification.class);
        util.exportExcel(response, list, "认证资料数据");
    }

    /**
     * 获取认证资料详细信息
     */
    @ApiOperation("获取认证资料详细信息")
    @PreAuthorize("@ss.hasPermi('system:certification:query')")
    @GetMapping(value = "/{certId}")
    public AjaxResult getInfo(@PathVariable("certId") Long certId)
    {
        return success(sysCertificationService.selectSysCertificationByCertId(certId));
    }

    /**
     * 新增认证资料
     */
    @ApiOperation("新增认证资料")
    @PreAuthorize("@ss.hasPermi('system:certification:add')")
    @Log(title = "认证资料", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody SysCertification sysCertification)
    {
        return toAjax(sysCertificationService.insertSysCertification(sysCertification));
    }

    /**
     * 修改认证资料
     */
    @ApiOperation("修改认证资料")
    @PreAuthorize("@ss.hasPermi('system:certification:edit')")
    @Log(title = "认证资料", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody SysCertification sysCertification)
    {
        return toAjax(sysCertificationService.updateSysCertification(sysCertification));
    }

    /**
     * 删除认证资料
     */
    @ApiOperation("删除认证资料")
    @PreAuthorize("@ss.hasPermi('system:certification:remove')")
    @Log(title = "认证资料", businessType = BusinessType.DELETE)
	@DeleteMapping("/{certIds}")
    public AjaxResult remove(@PathVariable Long[] certIds)
    {
        return toAjax(sysCertificationService.deleteSysCertificationByCertIds(certIds));
    }
}
