package com.ruoyi.system.controller;

import java.io.File;
import java.util.List;
import javax.servlet.http.HttpServletResponse;

import com.ruoyi.common.config.RuoYiConfig;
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
import com.ruoyi.system.domain.SysUniversity;
import com.ruoyi.system.service.ISysUniversityService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;
import org.springframework.web.multipart.MultipartFile;

/**
 * 大学信息Controller
 * 
 * @author subingbo
 * @date 2025-10-24
 */
@Api(tags = "大学信息管理")
@RestController
@RequestMapping("/system/university")
public class SysUniversityController extends BaseController
{
    @Autowired
    private ISysUniversityService sysUniversityService;

    /**
     * 查询大学信息列表
     */
    @ApiOperation("查询大学信息列表")
    @PreAuthorize("@ss.hasPermi('system:university:list')")
    @GetMapping("/list")
    public TableDataInfo list(SysUniversity sysUniversity)
    {
        startPage();
        List<SysUniversity> list = sysUniversityService.selectSysUniversityList(sysUniversity);
        return getDataTable(list);
    }

    /**
     * 导出大学信息列表
     */
    @ApiOperation("导出大学信息列表")
    @PreAuthorize("@ss.hasPermi('system:university:export')")
    @Log(title = "大学信息", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, SysUniversity sysUniversity)
    {
        List<SysUniversity> list = sysUniversityService.selectSysUniversityList(sysUniversity);
        ExcelUtil<SysUniversity> util = new ExcelUtil<SysUniversity>(SysUniversity.class);
        util.exportExcel(response, list, "大学信息数据");
    }

    /**
     * 获取大学信息详细信息
     */
    @ApiOperation("获取大学信息详细信息")
    @PreAuthorize("@ss.hasPermi('system:university:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(sysUniversityService.selectSysUniversityById(id));
    }

    /**
     * 获取所有院校信息
     */
    @ApiOperation("获取所有院校信息")
    @PreAuthorize("@ss.hasPermi('system:university:query')")
    @GetMapping("/getAllInfo")
    public AjaxResult getAllInfo()
    {
        List<SysUniversity> universities = sysUniversityService.selectSysUniversityList(new SysUniversity());
        return success(universities);
    }

    /**
     * 新增大学信息
     */
    @ApiOperation("新增大学信息")
    @PreAuthorize("@ss.hasPermi('system:university:add')")
    @Log(title = "大学信息", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody SysUniversity sysUniversity)
    {
        return toAjax(sysUniversityService.insertSysUniversity(sysUniversity));
    }

    /**
     * 修改大学信息
     */
    @ApiOperation("修改大学信息")
    @PreAuthorize("@ss.hasPermi('system:university:edit')")
    @Log(title = "大学信息", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody SysUniversity sysUniversity)
    {
        return toAjax(sysUniversityService.updateSysUniversity(sysUniversity));
    }

    /**
     * 删除大学信息
     */
    @ApiOperation("删除大学信息")
    @PreAuthorize("@ss.hasPermi('system:university:remove')")
    @Log(title = "大学信息", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(sysUniversityService.deleteSysUniversityByIds(ids));
    }

    /**
     * 实现批量上传
     */
    //@Test
    @PreAuthorize("@ss.hasPermi('system:university:add')")
    @ApiOperation("实现批量上传")
    @Log(title = "实现批量上传", businessType = BusinessType.UPDATE)
    @PostMapping("/excelUpload")
    public AjaxResult excelUpload(MultipartFile file) throws Exception {
//        if (file.isEmpty()) {
//            return AjaxResult.error("上传文件为空");
//        }
//        String path = RuoYiConfig.getUploadPath() + "/university";
//        File desc = new File(path + "/" + file.getOriginalFilename());
//        file.transferTo(desc);

//        // 1. 准备目录
//        String path = RuoYiConfig.getUploadPath() + "/university";
//        File dir = new File(path);
//        if (!dir.exists()) dir.mkdirs();
//
//        // 2. 落盘
//        String fileName = System.currentTimeMillis() + "_" + file.getOriginalFilename();
//        File target = new File(dir, fileName);
//        file.transferTo(target);


        /* 实现将Excel数据批量存入数据库 */
        /*================================================================================================*/
        ExcelUtil<SysUniversity> util = new ExcelUtil<SysUniversity>(SysUniversity.class);
        List<SysUniversity> list = util.importEasyExcel(file.getInputStream());

        /*================================================================================================*/
        return toAjax(sysUniversityService.insertSysUniversityBatch(list)); //影响行数大于0会返回成功，否则失败
        //return AjaxResult.success();
    }

}
