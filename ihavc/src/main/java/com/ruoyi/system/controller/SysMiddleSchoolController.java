package com.ruoyi.system.controller;

import java.util.List;
import javax.servlet.http.HttpServletResponse;

import com.ruoyi.common.utils.StringUtils;
import com.ruoyi.common.utils.file.FileUtils;
import com.ruoyi.common.utils.file.FileUploadUtils;
import com.ruoyi.common.utils.file.FileUtils;
import com.ruoyi.system.domain.SysMessage;
import com.ruoyi.system.service.ISysMessageService;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import com.ruoyi.common.annotation.Log;
import com.ruoyi.common.core.controller.BaseController;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.common.enums.BusinessType;
import com.ruoyi.system.domain.SysMiddleSchool;
import com.ruoyi.system.service.ISysMiddleSchoolService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;
import com.ruoyi.system.domain.vo.SysMiddleSchoolWithLecturesVo;

/**
 * 中学信息Controller
 * 
 * @author ruoyi
 * @date 2025-12-21
 */
@Api(tags = "中学信息管理")
@RestController
@RequestMapping("/system/school")
public class SysMiddleSchoolController extends BaseController
{
    private static final Logger logger = LoggerFactory.getLogger(SysMiddleSchoolController.class);

    @Autowired
    private ISysMiddleSchoolService sysMiddleSchoolService;

    @Autowired
    private ISysMessageService sysMessageService;

    /**
     * 查询中学信息列表
     */
    @ApiOperation("查询中学信息列表")
    @PreAuthorize("@ss.hasPermi('system:school:list')")
    @GetMapping("/list")
    public TableDataInfo list(SysMiddleSchool sysMiddleSchool)
    {
        startPage();
        List<SysMiddleSchool> list = sysMiddleSchoolService.selectSysMiddleSchoolList(sysMiddleSchool);
        return getDataTable(list);
    }

    /**
     * 导出中学信息列表
     */
    @ApiOperation("导出中学信息列表")
    @PreAuthorize("@ss.hasPermi('system:school:export')")
    @Log(title = "中学信息", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, SysMiddleSchool sysMiddleSchool)
    {
        List<SysMiddleSchool> list = sysMiddleSchoolService.selectSysMiddleSchoolList(sysMiddleSchool);
        ExcelUtil<SysMiddleSchool> util = new ExcelUtil<SysMiddleSchool>(SysMiddleSchool.class);
        util.exportExcel(response, list, "中学信息数据");
    }

    /**
     * 获取中学信息详细信息
     */
    @ApiOperation("获取中学信息详细信息")
//    @PreAuthorize("@ss.hasPermi('system:school:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(sysMiddleSchoolService.selectSysMiddleSchoolById(id));
    }

    /**
     * 新增中学信息
     */
    @ApiOperation("新增中学信息")
    @PreAuthorize("@ss.hasPermi('system:school:add')")
    @Log(title = "中学信息", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody SysMiddleSchool sysMiddleSchool)
    {
        return toAjax(sysMiddleSchoolService.insertSysMiddleSchool(sysMiddleSchool));
    }

    /**
     * 修改中学信息
     */
    @ApiOperation("修改中学信息")
    @PreAuthorize("@ss.hasPermi('system:school:edit')")
    @Log(title = "中学信息", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody SysMiddleSchool sysMiddleSchool)
    {
        return toAjax(sysMiddleSchoolService.updateSysMiddleSchool(sysMiddleSchool));
    }

    /**
     * 删除中学信息
     */
    @ApiOperation("删除中学信息")
    @PreAuthorize("@ss.hasPermi('system:school:remove')")
    @Log(title = "中学信息", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(sysMiddleSchoolService.deleteSysMiddleSchoolByIds(ids));
    }

    /**
     * 校徽上传
     */
    @Transactional(rollbackFor = Exception.class)
    @ApiOperation("校徽上传")
    @PreAuthorize("@ss.hasPermi('system:school:edit')")
    @Log(title = "校徽上传", businessType = BusinessType.UPDATE)
    @PostMapping("/uploadBadge")
    public AjaxResult uploadBadge(@RequestParam("file") MultipartFile file, @RequestParam Long id) throws Exception
    {
        if (file.isEmpty())
        {
            return error("上传文件不能为空");
        }

        try {

            String path = FileUploadUtils.upload(file);

            logger.info("校徽文件保存成功");

            SysMiddleSchool sysMiddleSchool = sysMiddleSchoolService.selectSysMiddleSchoolById(id);
            sysMiddleSchool.setLogo(path);
            sysMiddleSchoolService.updateSysMiddleSchool(sysMiddleSchool);

            AjaxResult ajax = AjaxResult.success();
            ajax.put("imgUrl", path);
            ajax.put("fileName", file.getOriginalFilename());
            ajax.put("filePath", path); // 保存到数据库的路径
            return ajax;

        } catch (Exception e) {
            logger.error("校徽上传失败", e);
            return error("上传失败: " + e.getMessage());
        }
    }

    /**
     * 更新中学校徽
     */
    @ApiOperation("更新中学校徽")
    @PreAuthorize("@ss.hasPermi('system:school:edit')")
    @Log(title = "更新中学校徽", businessType = BusinessType.UPDATE)
    @PostMapping("/updateBadge/{schoolId}")
    public AjaxResult updateSchoolBadge(
            @PathVariable Long schoolId,
            @RequestParam("file") MultipartFile file) throws Exception
    {
        if (file.isEmpty()) {
            return error("上传文件不能为空");
        }

        // 获取中学信息
        SysMiddleSchool school = sysMiddleSchoolService.selectSysMiddleSchoolById(schoolId);
        if (school == null) {
            return error("中学信息不存在");
        }

        // 删除旧的校徽文件（如果有）
        if (StringUtils.isNotEmpty(school.getLogo())) {
            deleteBadgeFile(school.getLogo());
        }

        // 上传新校徽
        AjaxResult uploadResult = uploadBadge(file, schoolId);
        if (!uploadResult.isSuccess()) {
            return uploadResult;
        }

        // 获取上传的文件路径
        String newBadgePath = (String) uploadResult.get("filePath");

        // 更新数据库中的校徽路径
        school.setLogo(newBadgePath);
        int result = sysMiddleSchoolService.updateSysMiddleSchool(school);

        if (result > 0) {
            new Thread(() -> {
                // 发送消息
                SysMessage sysMessage = new SysMessage();
                sysMessage.setTitle(school.getName() + "更新校徽成功");
                sysMessage.setContent(school.getName() + "成功更新了校徽。");
                sysMessage.setImportant("1");
                sysMessage.setHandleStatus("0");
                sysMessage.setFromUser(getUsername());
                sysMessage.setToDept("4");
                sysMessage.setToName("管理员");
                sysMessage.setStatus("0");
                sysMessageService.insertSysMessage(sysMessage);
            }).start();
            return success("校徽更新成功");
        } else {
            // 如果数据库更新失败，删除刚上传的文件
            deleteBadgeFile(newBadgePath);
            return error("校徽更新失败");
        }
    }

    private boolean deleteBadgeFile(String badgePath) {
        if (StringUtils.isEmpty(badgePath)) {
            return false;
        }
        return FileUtils.deleteFile(badgePath);
    }

    /**
     * 删除中学校徽
     */
    @ApiOperation("删除中学校徽")
    @PreAuthorize("@ss.hasPermi('system:school:edit')")
    @Log(title = "删除中学校徽", businessType = BusinessType.DELETE)
    @DeleteMapping("/deleteBadge/{schoolId}")
    public AjaxResult deleteSchoolBadge(@PathVariable Long schoolId)
    {
        try {
            SysMiddleSchool school = sysMiddleSchoolService.selectSysMiddleSchoolById(schoolId);
            if (school == null) {
                return error("中学信息不存在");
            }

            if (StringUtils.isEmpty(school.getLogo())) {
                return error("该中学没有校徽文件");
            }

            // 删除物理文件
            boolean fileDeleted = deleteBadgeFile(school.getLogo());

            // 更新数据库，清空校徽路径
            school.setLogo("");
            int result = sysMiddleSchoolService.updateSysMiddleSchool(school);

            if (result > 0) {
                String message = fileDeleted ? "校徽删除成功" : "校徽路径已清除，但文件删除失败";
                return success(message);
            } else {
                return error("校徽删除失败");
            }

        } catch (Exception e) {
            logger.error("删除校徽失败", e);
            return error("删除校徽失败: " + e.getMessage());
        }
    }

    /**
     * 获取中学信息及其宣讲会列表
     */
    @ApiOperation("获取中学信息及其宣讲会列表")
    @GetMapping(value = "/withLectures/{id}")
    public AjaxResult getSchoolWithLectures(@PathVariable("id") Long id)
    {
        return success(sysMiddleSchoolService.selectSysMiddleSchoolWithLecturesById(id));
    }
}
