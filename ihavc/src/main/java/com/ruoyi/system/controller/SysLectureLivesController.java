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
import com.ruoyi.system.domain.SysLectureLives;
import com.ruoyi.system.domain.vo.SysLectureLiveVo;
import com.ruoyi.system.service.ISysLectureLivesService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 查询中学宣讲会的直播间Controller
 * 
 * @author ruoyi
 * @date 2025-12-17
 */
@Api(tags = "查询中学宣讲会的直播间管理")
@RestController
@RequestMapping("/system/lives")
public class SysLectureLivesController extends BaseController
{
    @Autowired
    private ISysLectureLivesService sysLectureLivesService;

    /**
     * 查询查询中学宣讲会的直播间列表（包含中学信息）
     */
    @ApiOperation("查询查询中学宣讲会的直播间列表")
//    @PreAuthorize("@ss.hasPermi('system:lives:list')")
    @GetMapping("/list")
    public TableDataInfo list(SysLectureLives sysLectureLives)
    {
        startPage();
        List<SysLectureLiveVo> list = sysLectureLivesService.selectSysLectureLivesListWithMiddleSchool(sysLectureLives);
        return getDataTable(list);
    }

    /**
     * 导出查询中学宣讲会的直播间列表
     */
    @ApiOperation("导出查询中学宣讲会的直播间列表")
    @PreAuthorize("@ss.hasPermi('system:lives:export')")
    @Log(title = "查询中学宣讲会的直播间", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, SysLectureLives sysLectureLives)
    {
        List<SysLectureLives> list = sysLectureLivesService.selectSysLectureLivesList(sysLectureLives);
        ExcelUtil<SysLectureLives> util = new ExcelUtil<SysLectureLives>(SysLectureLives.class);
        util.exportExcel(response, list, "查询中学宣讲会的直播间数据");
    }

    /**
     * 获取查询中学宣讲会的直播间详细信息,会返回直播间下的院校信息包括老师信息等
     */
    @ApiOperation("获取查询中学宣讲会的直播间详细信息")
    // @PreAuthorize("@ss.hasPermi('system:lives:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(sysLectureLivesService.selectSysLectureLivesById(id));
    }

    /**
     * 新增查询中学宣讲会的直播间
     */
    @ApiOperation("新增查询中学宣讲会的直播间")
    @PreAuthorize("@ss.hasPermi('system:lives:add')")
    @Log(title = "查询中学宣讲会的直播间", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody SysLectureLives sysLectureLives)
    {
        return toAjax(sysLectureLivesService.insertSysLectureLives(sysLectureLives));
    }

    /**
     * 修改查询中学宣讲会的直播间
     */
    @ApiOperation("修改查询中学宣讲会的直播间")
    @PreAuthorize("@ss.hasPermi('system:lives:edit')")
    @Log(title = "查询中学宣讲会的直播间", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody SysLectureLives sysLectureLives)
    {
        return toAjax(sysLectureLivesService.updateSysLectureLives(sysLectureLives));
    }

    /**
     * 删除查询中学宣讲会的直播间
     */
    @ApiOperation("删除查询中学宣讲会的直播间")
    @PreAuthorize("@ss.hasPermi('system:lives:remove')")
    @Log(title = "查询中学宣讲会的直播间", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(sysLectureLivesService.deleteSysLectureLivesByIds(ids));
    }
}
