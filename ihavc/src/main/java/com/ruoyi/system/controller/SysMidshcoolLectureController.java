package com.ruoyi.system.controller;

import java.util.List;
import javax.servlet.http.HttpServletResponse;

import com.ruoyi.system.domain.SysLectureLives;
import com.ruoyi.system.service.ISysLectureLivesService;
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
import com.ruoyi.system.domain.SysMidshcoolLecture;
import com.ruoyi.system.service.ISysMidshcoolLectureService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 中学在线咨询会信息Controller
 * 
 * @author ruoyi
 * @date 2025-11-18
 */
@Api(tags = "中学在线咨询会信息管理")
@RestController
@RequestMapping("/system/lecture")
public class SysMidshcoolLectureController extends BaseController
{
    @Autowired
    private ISysMidshcoolLectureService sysMidshcoolLectureService;

    @Autowired
    private ISysLectureLivesService sysLectureLivesService;

    /**
     * 查询中学在线咨询会信息列表
     */
    @ApiOperation("查询中学在线咨询会信息列表")
//    @PreAuthorize("@ss.hasPermi('system:lecture:list')")
    @GetMapping("/list")
    public TableDataInfo list(SysMidshcoolLecture sysMidshcoolLecture)
    {
        startPage();
        List<SysMidshcoolLecture> list = sysMidshcoolLectureService.selectSysMidshcoolLectureList(sysMidshcoolLecture);
        return getDataTable(list);
    }

    /**
     * 导出中学在线咨询会信息列表
     */
    @ApiOperation("导出中学在线咨询会信息列表")
    @PreAuthorize("@ss.hasPermi('system:lecture:export')")
    @Log(title = "中学在线咨询会信息", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, SysMidshcoolLecture sysMidshcoolLecture)
    {
        List<SysMidshcoolLecture> list = sysMidshcoolLectureService.selectSysMidshcoolLectureList(sysMidshcoolLecture);
        ExcelUtil<SysMidshcoolLecture> util = new ExcelUtil<SysMidshcoolLecture>(SysMidshcoolLecture.class);
        util.exportExcel(response, list, "中学在线咨询会信息数据");
    }

    /**
     * 获取中学在线咨询会信息详细信息
     */
    @ApiOperation("获取中学在线咨询会信息详细信息")
//    @PreAuthorize("@ss.hasPermi('system:lecture:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(sysMidshcoolLectureService.selectSysMidshcoolLectureById(id));
    }

    /**
     * 新增中学在线咨询会信息
     */
    @ApiOperation("新增中学在线咨询会信息")
    @PreAuthorize("@ss.hasPermi('system:lecture:add')")
    @Log(title = "中学在线咨询会信息", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody SysMidshcoolLecture sysMidshcoolLecture)
    {
        return toAjax(sysMidshcoolLectureService.insertSysMidshcoolLecture(sysMidshcoolLecture));
    }

    /**
     * 修改中学在线咨询会信息
     */
    @ApiOperation("修改中学在线咨询会信息")
    @PreAuthorize("@ss.hasPermi('system:lecture:edit')")
    @Log(title = "中学在线咨询会信息", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody SysMidshcoolLecture sysMidshcoolLecture)
    {
        return toAjax(sysMidshcoolLectureService.updateSysMidshcoolLecture(sysMidshcoolLecture));
    }

    /**
     * 删除中学在线咨询会信息
     */
    @ApiOperation("删除中学在线咨询会信息")
    @PreAuthorize("@ss.hasPermi('system:lecture:remove')")
    @Log(title = "中学在线咨询会信息", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(sysMidshcoolLectureService.deleteSysMidshcoolLectureByIds(ids));
    }

    /**
     * 按分钟时间查询中学在线咨询会信息
     */
    @ApiOperation("按分钟时间查询中学在线咨询会信息")
    @PreAuthorize("@ss.hasPermi('system:lecture:list')")
    @GetMapping("/minute/{minuteTime}")
    public TableDataInfo listByMinuteTime(@PathVariable String minuteTime)
    {
        startPage();
        List<SysMidshcoolLecture> list = sysMidshcoolLectureService.selectSysMidshcoolLectureByMinuteTime(minuteTime);
        return getDataTable(list);
    }

    /**
     * 按时间范围查询中学在线咨询会信息
     */
    @ApiOperation("按时间范围查询中学在线咨询会信息")
    @PreAuthorize("@ss.hasPermi('system:lecture:list')")
    @GetMapping("/timerange")
    public TableDataInfo listByTimeRange(SysMidshcoolLecture sysMidshcoolLecture)
    {
        startPage();
        List<SysMidshcoolLecture> list = sysMidshcoolLectureService.selectSysMidshcoolLectureByTimeRange(sysMidshcoolLecture);
        return getDataTable(list);
    }

    /**
     * 查询当前分钟的中学在线咨询会信息
     */
    @ApiOperation("查询当前分钟的中学在线咨询会信息")
    @PreAuthorize("@ss.hasPermi('system:lecture:list')")
    @GetMapping("/current")
    public TableDataInfo listCurrentMinute()
    {
        startPage();
        List<SysMidshcoolLecture> list = sysMidshcoolLectureService.selectSysMidshcoolLectureByCurrentMinute();
        return getDataTable(list);
    }

    /**
     * 按开始时间查询中学在线咨询会信息
     */
    @ApiOperation("按开始时间查询中学在线咨询会信息")
    @PreAuthorize("@ss.hasPermi('system:lecture:list')")
    @GetMapping("/start/{startTime}")
    public TableDataInfo listByStartTime(@PathVariable String startTime)
    {
        startPage();
        List<SysMidshcoolLecture> list = sysMidshcoolLectureService.selectSysMidshcoolLectureByStartTime(startTime);
        return getDataTable(list);
    }

    /**
     * 按结束时间查询中学在线咨询会信息
     */
    @ApiOperation("按结束时间查询中学在线咨询会信息")
    @PreAuthorize("@ss.hasPermi('system:lecture:list')")
    @GetMapping("/end/{endTime}")
    public TableDataInfo listByEndTime(@PathVariable String endTime)
    {
        startPage();
        List<SysMidshcoolLecture> list = sysMidshcoolLectureService.selectSysMidshcoolLectureByEndTime(endTime);
        return getDataTable(list);
    }

    /**
     * 查询中学宣讲会下的所有院校直播间
     */
    @ApiOperation("查询中学宣讲会下的所有院校直播间")
    @GetMapping("/school/{id}")
    public TableDataInfo listSchool(@PathVariable Long id){
        startPage();
        List<SysLectureLives> sysLectureLives = sysLectureLivesService.selectSysLectureLivesByMidshcoolId(id);
        return getDataTable((List<SysLectureLives>) sysLectureLives);
    }

}
