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
import com.ruoyi.system.domain.SysOpenCollege;
import com.ruoyi.system.service.ISysOpenCollegeService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 院校开放日和学院关联表Controller
 * 
 * @author ruoyi
 * @date 2025-12-02
 */
@Api(tags = "院校开放日和学院关联表管理")
@RestController
@RequestMapping("/system/opendaycollege")
public class SysOpenCollegeController extends BaseController
{
    @Autowired
    private ISysOpenCollegeService sysOpenCollegeService;

    /**
     * 查询院校开放日和学院关联表列表
     */
    @ApiOperation("查询院校开放日和学院关联表列表")
//    @PreAuthorize("@ss.hasPermi('system:college:list')")
    @GetMapping("/list")
    public TableDataInfo list(SysOpenCollege sysOpenCollege)
    {
        startPage();
        List<SysOpenCollege> list = sysOpenCollegeService.selectSysOpenCollegeList(sysOpenCollege);
        return getDataTable(list);
    }

    /**
     * 导出院校开放日和学院关联表列表
     */
    @ApiOperation("导出院校开放日和学院关联表列表")
    @PreAuthorize("@ss.hasPermi('system:college:export')")
    @Log(title = "院校开放日和学院关联表", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, SysOpenCollege sysOpenCollege)
    {
        List<SysOpenCollege> list = sysOpenCollegeService.selectSysOpenCollegeList(sysOpenCollege);
        ExcelUtil<SysOpenCollege> util = new ExcelUtil<SysOpenCollege>(SysOpenCollege.class);
        util.exportExcel(response, list, "院校开放日和学院关联表数据");
    }

    /**
     * 获取院校开放日和学院关联表详细信息
     */
    @ApiOperation("获取院校开放日和学院关联表详细信息")
//    @PreAuthorize("@ss.hasPermi('system:college:query')")
    @GetMapping(value = "/{openDayId}")
    public AjaxResult getInfo(@PathVariable("openDayId") Long openDayId)
    {
        return success(sysOpenCollegeService.selectSysOpenCollegeByOpenDayId(openDayId));
    }

    /**
     * 新增院校开放日和学院关联表
     */
    @ApiOperation("新增院校开放日和学院关联表")
    @PreAuthorize("@ss.hasPermi('system:college:add')")
    @Log(title = "院校开放日和学院关联表", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody SysOpenCollege sysOpenCollege)
    {
        return toAjax(sysOpenCollegeService.insertSysOpenCollege(sysOpenCollege));
    }

    /**
     * 修改院校开放日和学院关联表
     */
    @ApiOperation("修改院校开放日和学院关联表")
    @PreAuthorize("@ss.hasPermi('system:college:edit')")
    @Log(title = "院校开放日和学院关联表", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody SysOpenCollege sysOpenCollege)
    {
        return toAjax(sysOpenCollegeService.updateSysOpenCollege(sysOpenCollege));
    }

    /**
     * 删除院校开放日和学院关联表
     */
    @ApiOperation("删除院校开放日和学院关联表")
//    @PreAuthorize("@ss.hasPermi('system:college:remove')")
    @Log(title = "院校开放日和学院关联表", businessType = BusinessType.DELETE)
	@DeleteMapping("/{openDayIds}")
    public AjaxResult remove(@PathVariable Long[] openDayIds)
    {
        return toAjax(sysOpenCollegeService.deleteSysOpenCollegeByOpenDayIds(openDayIds));
    }
    
    /**
     * 删除特定开放日下的特定学院关联关系
     */
    @ApiOperation("删除特定开放日下的特定学院关联关系")
//    @PreAuthorize("@ss.hasPermi('system:college:remove')")
    @Log(title = "院校开放日和学院关联表", businessType = BusinessType.DELETE)
    @DeleteMapping("/byOpenDayAndCollege/{openDayId}/{collegeId}")
    public AjaxResult removeByOpenDayAndCollege(@PathVariable Long openDayId, @PathVariable Long collegeId)
    {
        return toAjax(sysOpenCollegeService.deleteSysOpenCollegeByOpenDayAndCollegeId(openDayId, collegeId));
    }
}
