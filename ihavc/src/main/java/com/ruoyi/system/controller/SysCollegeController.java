package com.ruoyi.system.controller;

import java.io.File;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;
import javax.servlet.http.HttpServletResponse;

import com.ruoyi.common.config.RuoYiConfig;
import com.ruoyi.common.utils.StringUtils;
import com.ruoyi.common.utils.file.FileUploadUtils;
import com.ruoyi.common.utils.file.FileUtils;
import com.ruoyi.common.utils.file.MimeTypeUtils;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import com.ruoyi.common.annotation.Log;
import com.ruoyi.common.core.controller.BaseController;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.common.enums.BusinessType;
import com.ruoyi.system.domain.SysCollege;
import com.ruoyi.system.domain.SysOpenDay;
import com.ruoyi.system.domain.dto.OpenDayTeacherAssignDto;
import com.ruoyi.system.domain.dto.TeacherBasicInfo;
import com.ruoyi.system.service.ISysCollegeService;
import com.ruoyi.system.service.ISysOpenTeacherService;
import com.ruoyi.system.service.ISysOpenCollegeService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 学院信息Controller
 * 
 * @author ruoyi
 * @date 2025-11-14
 */
@Api(tags = "学院信息管理")
@RestController
@RequestMapping("/system/college")
public class SysCollegeController extends BaseController
{
    @Autowired
    private ISysCollegeService sysCollegeService;

    @Autowired
    private ISysOpenTeacherService sysOpenTeacherService;
    
    @Autowired
    private ISysOpenCollegeService sysOpenCollegeService;

    /**
     * 查询学院信息列表
     */
    @ApiOperation("查询学院信息列表")
    @PreAuthorize("@ss.hasPermi('system:college:list')")
    @GetMapping("/list")
    public TableDataInfo list(SysCollege sysCollege)
    {
        startPage();
        List<SysCollege> list = sysCollegeService.selectSysCollegeList(sysCollege);
        return getDataTable(list);
    }

    /**
     * 导出学院信息列表
     */
    @ApiOperation("导出学院信息列表")
    @PreAuthorize("@ss.hasPermi('system:college:export')")
    @Log(title = "学院信息", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, SysCollege sysCollege)
    {
        List<SysCollege> list = sysCollegeService.selectSysCollegeList(sysCollege);
        ExcelUtil<SysCollege> util = new ExcelUtil<SysCollege>(SysCollege.class);
        util.exportExcel(response, list, "学院信息数据");
    }

    /**
     * 获取学院信息详细信息
     */
    @ApiOperation("获取学院信息详细信息")
    @PreAuthorize("@ss.hasPermi('system:college:query')")
    @GetMapping(value = "/{collegeId}")
    public AjaxResult getInfo(@PathVariable("collegeId") Long collegeId)
    {
        return success(sysCollegeService.selectSysCollegeByCollegeId(collegeId));
    }

    /**
     * 新增学院信息
     */
    @ApiOperation("新增学院信息")
    @PreAuthorize("@ss.hasPermi('system:college:add')")
    @Log(title = "学院信息", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody SysCollege sysCollege)
    {
        return toAjax(sysCollegeService.insertSysCollege(sysCollege));
    }

    /**
     * 修改学院信息
     */
    @ApiOperation("修改学院信息")
    @PreAuthorize("@ss.hasPermi('system:college:edit')")
    @Log(title = "学院信息", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody SysCollege sysCollege)
    {
        return toAjax(sysCollegeService.updateSysCollege(sysCollege));
    }

    /**
     * 删除学院信息
     */
    @ApiOperation("删除学院信息")
    @PreAuthorize("@ss.hasPermi('system:college:remove')")
    @Log(title = "学院信息", businessType = BusinessType.DELETE)
	@DeleteMapping("/{collegeIds}")
    public AjaxResult remove(@PathVariable Long[] collegeIds)
    {
        return toAjax(sysCollegeService.deleteSysCollegeByCollegeIds(collegeIds));
    }

    /**
     * 院徽上传（专门用于学院院徽）
     */
    @Transactional(rollbackFor = Exception.class)
    @ApiOperation("院徽上传")
    @PreAuthorize("@ss.hasPermi('system:college:edit')")
    @Log(title = "院徽上传", businessType = BusinessType.UPDATE)
    @PostMapping("/uploadBadge")
    public AjaxResult uploadBadge(@RequestParam("file") MultipartFile file, @RequestParam Long collegeId) throws Exception
    {
        if (file.isEmpty())
        {
            return error("上传文件不能为空");
        }

        try {

            String path = FileUploadUtils.upload(file);

            logger.info("院徽文件保存成功");

            SysCollege sysCollege = sysCollegeService.selectSysCollegeByCollegeId(collegeId);
            sysCollege.setLogo(path);
            sysCollegeService.updateSysCollege(sysCollege);

            AjaxResult ajax = AjaxResult.success();
            ajax.put("imgUrl", path);
            ajax.put("fileName", file.getOriginalFilename());
            ajax.put("filePath", path); // 保存到数据库的路径
            return ajax;

        } catch (Exception e) {
            logger.error("院徽上传失败", e);
            return error("上传失败: " + e.getMessage());
        }
    }

    /**
     * 更新学院院徽
     */
    @ApiOperation("更新学院院徽")
    @PreAuthorize("@ss.hasPermi('system:college:edit')")
    @Log(title = "更新学院院徽", businessType = BusinessType.UPDATE)
    @PostMapping("/updateBadge/{collegeId}")
    public AjaxResult updateCollegeBadge(
            @PathVariable Long collegeId,
            @RequestParam("file") MultipartFile file) throws Exception
    {
        if (file.isEmpty()) {
            return error("上传文件不能为空");
        }

        // 获取学院信息
        SysCollege college = sysCollegeService.selectSysCollegeByCollegeId(collegeId);
        if (college == null) {
            return error("学院信息不存在");
        }

        // 删除旧的院徽文件（如果有）
        if (StringUtils.isNotEmpty(college.getLogo())) {
            deleteBadgeFile(college.getLogo());
        }

        // 上传新院徽
        AjaxResult uploadResult = uploadBadge(file, collegeId);
        if (!uploadResult.isSuccess()) {
            return uploadResult;
        }

        // 获取上传的文件路径
        String newBadgePath = (String) uploadResult.get("filePath");

        // 更新数据库中的院徽路径
        college.setLogo(newBadgePath);
        int result = sysCollegeService.updateSysCollege(college);

        if (result > 0) {
            return success("院徽更新成功");
        } else {
            // 如果数据库更新失败，删除刚上传的文件
            deleteBadgeFile(newBadgePath);
            return error("院徽更新失败");
        }
    }

    private boolean deleteBadgeFile(String badgePath) {
        if (StringUtils.isEmpty(badgePath)) {
            return false;
        }
        return FileUtils.deleteFile(badgePath);
    }

    /**
     * 删除学院院徽
     */
    @ApiOperation("删除学院院徽")
    @PreAuthorize("@ss.hasPermi('system:college:edit')")
    @Log(title = "删除学院院徽", businessType = BusinessType.DELETE)
    @DeleteMapping("/deleteBadge/{collegeId}")
    public AjaxResult deleteCollegeBadge(@PathVariable Long collegeId)
    {
        try {
            SysCollege college = sysCollegeService.selectSysCollegeByCollegeId(collegeId);
            if (college == null) {
                return error("学院信息不存在");
            }

            if (StringUtils.isEmpty(college.getLogo())) {
                return error("该学院没有院徽文件");
            }

            // 删除物理文件
            boolean fileDeleted = deleteBadgeFile(college.getLogo());

            // 更新数据库，清空院徽路径
            college.setLogo("");
            int result = sysCollegeService.updateSysCollege(college);

            if (result > 0) {
                String message = fileDeleted ? "院徽删除成功" : "院徽路径已清除，但文件删除失败";
                return success(message);
            } else {
                return error("院徽删除失败");
            }

        } catch (Exception e) {
            logger.error("删除院徽失败", e);
            return error("删除院徽失败: " + e.getMessage());
        }
    }

    /**
     * 批量指派教师到开放日
     */
    @ApiOperation("批量指派教师到开放日")
    @PreAuthorize("@ss.hasPermi('system:teacher:add')")
    @Log(title = "开放日老师关联表", businessType = BusinessType.INSERT)
    @PostMapping("/batchAssign")
    public AjaxResult batchAssign(@RequestBody OpenDayTeacherAssignDto assignDto)
    {
        if (assignDto.getOpenId() == null || assignDto.getTeachers() == null || assignDto.getTeachers().isEmpty()) {
            return error("参数不能为空");
        }
        
        // 提取教师ID列表
        Long[] teacherIds = assignDto.getTeachers().stream()
            .filter(teacher -> teacher.getTeacherId() != null)
            .map(TeacherBasicInfo::getTeacherId)
            .toArray(Long[]::new);
        
        if (teacherIds.length == 0) {
            return error("教师ID不能为空");
        }
        
        int rows = sysOpenTeacherService.batchInsertSysOpenTeacher(assignDto.getOpenId(), teacherIds);
        return toAjax(rows);
    }
    
    /**
     * 查询学院参加的开放日详细信息
     */
    @ApiOperation("查询学院参加的开放日详细信息")
//    @PreAuthorize("@ss.hasPermi('system:college:query')")
    @GetMapping("/openDays/{collegeId}")
    public AjaxResult getOpenDaysByCollege(@PathVariable("collegeId") Long collegeId)
    {
        if (collegeId == null) {
            return error("学院ID不能为空");
        }
        
        List<SysOpenDay> openDays = sysOpenCollegeService.selectOpenDaysByCollegeId(collegeId);
        AjaxResult result = success();
        result.put("collegeId", collegeId);
        result.put("openDays", openDays);
        result.put("totalCount", openDays != null ? openDays.size() : 0);
        return result;
    }


}