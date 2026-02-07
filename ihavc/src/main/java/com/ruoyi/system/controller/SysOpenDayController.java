package com.ruoyi.system.controller;

import java.util.List;
import javax.servlet.http.HttpServletResponse;

import com.ruoyi.system.domain.vo.SysOpenDayWithCollegesVo;
import com.ruoyi.system.domain.vo.SysOpenDayWithUniversityVo;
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
import com.ruoyi.system.domain.SysOpenDay;
import com.ruoyi.system.service.ISysOpenDayService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 院校开放日Controller
 * 
 * @author ruoyi
 * @date 2025-12-02
 */
@Api(tags = "院校开放日管理")
@RestController
@RequestMapping("/system/day")
public class SysOpenDayController extends BaseController
{
    @Autowired
    private ISysOpenDayService sysOpenDayService;

    /**
     * 查询院校开放日列表
     */
    @ApiOperation("查询院校开放日列表")
//    @PreAuthorize("@ss.hasPermi('system:day:list')")
    @GetMapping("/list")
    public TableDataInfo list(SysOpenDay sysOpenDay)
    {
        startPage();
        List<SysOpenDay> list = sysOpenDayService.selectSysOpenDayList(sysOpenDay);
        return getDataTable(list);
    }

    /**
     * 导出院校开放日列表
     */
    @ApiOperation("导出院校开放日列表")
    @PreAuthorize("@ss.hasPermi('system:day:export')")
    @Log(title = "院校开放日", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, SysOpenDay sysOpenDay)
    {
        List<SysOpenDay> list = sysOpenDayService.selectSysOpenDayList(sysOpenDay);
        ExcelUtil<SysOpenDay> util = new ExcelUtil<SysOpenDay>(SysOpenDay.class);
        util.exportExcel(response, list, "院校开放日数据");
    }

    /**
     * 获取院校开放日详细信息
     */
    @ApiOperation("获取院校开放日详细信息")
//    @PreAuthorize("@ss.hasPermi('system:day:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(sysOpenDayService.selectSysOpenDayById(id));
    }

    /**
     * 新增院校开放日
     */
    @ApiOperation("新增院校开放日")
    //@PreAuthorize("@ss.hasPermi('system:day:add')")
    @Log(title = "院校开放日", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody SysOpenDay sysOpenDay)
    {
        return toAjax(sysOpenDayService.insertSysOpenDay(sysOpenDay));
    }

    /**
     * 修改院校开放日
     */
    @ApiOperation("修改院校开放日")
    //@PreAuthorize("@ss.hasPermi('system:day:edit')")
    @Log(title = "院校开放日", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody SysOpenDay sysOpenDay)
    {
        return toAjax(sysOpenDayService.updateSysOpenDay(sysOpenDay));
    }

    /**
     * 删除院校开放日
     */
    @ApiOperation("删除院校开放日")
    //@PreAuthorize("@ss.hasPermi('system:day:remove')")
    @Log(title = "院校开放日", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(sysOpenDayService.deleteSysOpenDayByIds(ids));
    }
    
    /**
     * 根据开放日ID查询开放日及关联学院信息
     */
    @ApiOperation("根据开放日ID查询开放日及关联学院信息")
//    @PreAuthorize("@ss.hasPermi('system:day:query')")
    @GetMapping("/detailWithColleges/{id}")
    public AjaxResult getOpenDayWithColleges(@PathVariable("id") Long id)
    {
        if (id == null) {
            return error("开放日ID不能为空");
        }
        
        SysOpenDayWithCollegesVo result = sysOpenDayService.selectOpenDayWithCollegesById(id);
        if (result == null) {
            return error("未找到指定的开放日信息");
        }
        
        return success(result);
    }
    
    /**
     * 根据开放日ID查询开放日、关联学院及大学信息
     */
    @ApiOperation("根据开放日ID查询开放日、关联学院及大学信息")
//    @PreAuthorize("@ss.hasPermi('system:day:query')")
    @GetMapping("/detailWithUniversity/{id}")
    public AjaxResult getOpenDayWithUniversity(@PathVariable("id") Long id)
    {
        if (id == null) {
            return error("开放日ID不能为空");
        }
        
        SysOpenDayWithUniversityVo result = sysOpenDayService.selectOpenDayWithUniversityById(id);
        if (result == null) {
            return error("未找到指定的开放日信息");
        }
        
        return success(result);
    }
}
