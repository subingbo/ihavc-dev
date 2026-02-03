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
import com.ruoyi.system.domain.SysUniversityTeacher;
import com.ruoyi.system.service.ISysUniversityTeacherService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 院校老师Controller
 * 
 * @author ruoyi
 * @date 2025-12-02
 */
@Api(tags = "院校老师管理")
@RestController
@RequestMapping("/system/teacher")
public class SysUniversityTeacherController extends BaseController
{
    @Autowired
    private ISysUniversityTeacherService sysUniversityTeacherService;

    /**
     * 查询院校老师列表
     */
    @ApiOperation("查询院校老师列表")
//    @PreAuthorize("@ss.hasPermi('system:teacher:list')")
    @GetMapping("/list")
    public TableDataInfo list(SysUniversityTeacher sysUniversityTeacher)
    {
        startPage();
        List<SysUniversityTeacher> list = sysUniversityTeacherService.selectSysUniversityTeacherList(sysUniversityTeacher);
        return getDataTable(list);
    }

    /**
     * 导出院校老师列表
     */
    @ApiOperation("导出院校老师列表")
//    @PreAuthorize("@ss.hasPermi('system:teacher:export')")
    @Log(title = "院校老师", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, SysUniversityTeacher sysUniversityTeacher)
    {
        List<SysUniversityTeacher> list = sysUniversityTeacherService.selectSysUniversityTeacherList(sysUniversityTeacher);
        ExcelUtil<SysUniversityTeacher> util = new ExcelUtil<SysUniversityTeacher>(SysUniversityTeacher.class);
        util.exportExcel(response, list, "院校老师数据");
    }

    /**
     * 获取院校老师详细信息
     */
    @ApiOperation("获取院校老师详细信息")
//    @PreAuthorize("@ss.hasPermi('system:teacher:query')")
    @GetMapping(value = "/{teacherId}")
    public AjaxResult getInfo(@PathVariable("teacherId") Long teacherId)
    {
        return success(sysUniversityTeacherService.selectSysUniversityTeacherByTeacherId(teacherId));
    }

    /**
     * 新增院校老师
     */
    @ApiOperation("新增院校老师")
//    @PreAuthorize("@ss.hasPermi('system:teacher:add')")
    @Log(title = "院校老师", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody SysUniversityTeacher sysUniversityTeacher)
    {
        return toAjax(sysUniversityTeacherService.insertSysUniversityTeacher(sysUniversityTeacher));
    }

    /**
     * 新增院校老师并关联直播间
     */
    @ApiOperation("新增院校老师并关联直播间")
//    @PreAuthorize("@ss.hasPermi('system:teacher:add')")
    @Log(title = "院校老师", businessType = BusinessType.INSERT)
    @PostMapping("/addWithLives")
    public AjaxResult addWithLives(@RequestBody Map<String, Object> params)
    {
        return success(sysUniversityTeacherService.insertTeacherWithLives(params));
    }

    /**
     * 修改院校老师并更新直播间关联
     */
    @ApiOperation("修改院校老师并更新直播间关联")
//    @PreAuthorize("@ss.hasPermi('system:teacher:edit')")
    @Log(title = "院校老师", businessType = BusinessType.UPDATE)
    @PutMapping("/updateWithLives")
    public AjaxResult updateWithLives(@RequestBody Map<String, Object> params)
    {
        return success(sysUniversityTeacherService.updateTeacherWithLives(params));
    }

    /**
     * 删除院校老师及其关联
     */
    @ApiOperation("删除院校老师及其关联")
//    @PreAuthorize("@ss.hasPermi('system:teacher:remove')")
    @Log(title = "院校老师", businessType = BusinessType.DELETE)
    @DeleteMapping("/deleteWithLives/{teacherIds}")
    public AjaxResult deleteWithLives(@PathVariable Long[] teacherIds)
    {
        return toAjax(sysUniversityTeacherService.deleteTeacherWithLives(teacherIds));
    }

    /**
     * 修改院校老师
     */
    @ApiOperation("修改院校老师")
//    @PreAuthorize("@ss.hasPermi('system:teacher:edit')")
    @Log(title = "院校老师", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody SysUniversityTeacher sysUniversityTeacher)
    {
        return toAjax(sysUniversityTeacherService.updateSysUniversityTeacher(sysUniversityTeacher));
    }

    /**
     * 删除院校老师
     */
    @ApiOperation("删除院校老师")
//    @PreAuthorize("@ss.hasPermi('system:teacher:remove')")
    @Log(title = "院校老师", businessType = BusinessType.DELETE)
	@DeleteMapping("/{teacherIds}")
    public AjaxResult remove(@PathVariable Long[] teacherIds)
    {
        return toAjax(sysUniversityTeacherService.deleteSysUniversityTeacherByTeacherIds(teacherIds));
    }

    /**
     * 根据学院ID查询教师列表
     */
    @ApiOperation("根据学院ID查询教师列表")
    @PreAuthorize("@ss.hasPermi('system:teacher:list')")
    @GetMapping("/byCollege/{collegeId}")
    public AjaxResult listByCollegeId(@PathVariable("collegeId") Long collegeId)
    {
        List<SysUniversityTeacher> list = sysUniversityTeacherService.selectSysUniversityTeacherListByCollegeId(collegeId);
        return success(list);
    }
}
