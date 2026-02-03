package com.ruoyi.system.controller;

import java.util.List;
import java.util.Map;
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
import com.ruoyi.system.domain.SysOpenTeacher;
import com.ruoyi.system.service.ISysOpenTeacherService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 开放日老师关联表Controller
 * 
 * @author ruoyi
 * @date 2026-02-03
 */
@Api(tags = "开放日老师关联表管理")
@RestController
@RequestMapping("/system/teacher")
public class SysOpenTeacherController extends BaseController
{
    @Autowired
    private ISysOpenTeacherService sysOpenTeacherService;

    /**
     * 查询开放日老师关联表列表
     */
    @ApiOperation("查询开放日老师关联表列表")
    @PreAuthorize("@ss.hasPermi('system:teacher:list')")
    @GetMapping("/list")
    public TableDataInfo list(SysOpenTeacher sysOpenTeacher)
    {
        startPage();
        List<SysOpenTeacher> list = sysOpenTeacherService.selectSysOpenTeacherList(sysOpenTeacher);
        return getDataTable(list);
    }

    /**
     * 导出开放日老师关联表列表
     */
    @ApiOperation("导出开放日老师关联表列表")
    @PreAuthorize("@ss.hasPermi('system:teacher:export')")
    @Log(title = "开放日老师关联表", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, SysOpenTeacher sysOpenTeacher)
    {
        List<SysOpenTeacher> list = sysOpenTeacherService.selectSysOpenTeacherList(sysOpenTeacher);
        ExcelUtil<SysOpenTeacher> util = new ExcelUtil<SysOpenTeacher>(SysOpenTeacher.class);
        util.exportExcel(response, list, "开放日老师关联表数据");
    }

    /**
     * 获取开放日老师关联表详细信息
     */
    @ApiOperation("获取开放日老师关联表详细信息")
    @PreAuthorize("@ss.hasPermi('system:teacher:query')")
    @GetMapping(value = "/{openId}")
    public AjaxResult getInfo(@PathVariable("openId") Long openId)
    {
        return success(sysOpenTeacherService.selectSysOpenTeacherByOpenId(openId));
    }

    /**
     * 新增开放日老师关联表
     */
    @ApiOperation("新增开放日老师关联表")
    @PreAuthorize("@ss.hasPermi('system:teacher:add')")
    @Log(title = "开放日老师关联表", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody SysOpenTeacher sysOpenTeacher)
    {
        return toAjax(sysOpenTeacherService.insertSysOpenTeacher(sysOpenTeacher));
    }

    /**
     * 修改开放日老师关联表
     */
    @ApiOperation("修改开放日老师关联表")
    @PreAuthorize("@ss.hasPermi('system:teacher:edit')")
    @Log(title = "开放日老师关联表", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody SysOpenTeacher sysOpenTeacher)
    {
        return toAjax(sysOpenTeacherService.updateSysOpenTeacher(sysOpenTeacher));
    }

    /**
     * 删除开放日老师关联表
     */
    @ApiOperation("删除开放日老师关联表")
    @PreAuthorize("@ss.hasPermi('system:teacher:remove')")
    @Log(title = "开放日老师关联表", businessType = BusinessType.DELETE)
	@DeleteMapping("/{openIds}")
    public AjaxResult remove(@PathVariable Long[] openIds)
    {
        return toAjax(sysOpenTeacherService.deleteSysOpenTeacherByOpenIds(openIds));
    }

    /**
     * 批量指派教师到开放日
     */
    @ApiOperation("批量指派教师到开放日")
    @PreAuthorize("@ss.hasPermi('system:teacher:add')")
    @Log(title = "开放日老师关联表", businessType = BusinessType.INSERT)
    @PostMapping("/batchAssign")
    public AjaxResult batchAssign(@RequestBody Map<String, Object> params)
    {
        Long openId = (Long) params.get("openId");
        Long[] teacherIds = (Long[]) params.get("teacherIds");
        
        if (openId == null || teacherIds == null || teacherIds.length == 0) {
            return error("参数不能为空");
        }
        
        int rows = sysOpenTeacherService.batchInsertSysOpenTeacher(openId, teacherIds);
        return toAjax(rows);
    }
}
