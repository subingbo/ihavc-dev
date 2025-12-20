package com.ruoyi.system.controller;

import java.io.File;
import java.util.List;
import javax.servlet.http.HttpServletResponse;

import com.ruoyi.common.config.RuoYiConfig;
import com.ruoyi.common.core.domain.model.LoginUser;
import com.ruoyi.common.utils.StringUtils;
import com.ruoyi.common.utils.file.FileUploadUtils;
import com.ruoyi.common.utils.file.FileUtils;
import com.ruoyi.common.utils.file.MimeTypeUtils;
import com.ruoyi.framework.web.service.TokenService;
import com.ruoyi.system.domain.SysMessage;
import com.ruoyi.system.domain.vo.SysUniversityVo;
import com.ruoyi.system.service.*;
import com.ruoyi.system.domain.LiveRoom;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;
import com.ruoyi.common.annotation.Log;
import com.ruoyi.common.core.controller.BaseController;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.common.enums.BusinessType;
import com.ruoyi.system.domain.SysUniversity;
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

    @Autowired
    private ILiveRoomService liveRoomService;

    private ISysMessageService sysMessageService;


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
    @PostMapping("/add")
    public AjaxResult add(@RequestBody SysUniversityVo sysUniversity)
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
    @Transactional(rollbackFor = Exception.class)
    @PreAuthorize("@ss.hasPermi('system:university:add')")
    @ApiOperation("实现批量上传")
    @Log(title = "实现批量上传", businessType = BusinessType.UPDATE)
    @PostMapping("/excelUpload")
    public AjaxResult excelUpload(@RequestParam("file") MultipartFile file) throws Exception {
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

//    /**
//     * 校徽上传（专门用于大学校徽）
//     */
//    @ApiOperation("校徽上传")
//    @PreAuthorize("@ss.hasPermi('system:university:edit')")
//    @Log(title = "校徽上传", businessType = BusinessType.UPDATE)
//    @PostMapping("/uploadBadge")
//    public AjaxResult uploadBadge(@RequestParam("file") MultipartFile file, @RequestParam Long id) throws Exception
//    {
//        if (file.isEmpty())
//        {
//            return error("上传文件不能为空");
//        }
//
////        // 验证文件类型
////        if (!FileUploadUtils.isAllowedExtension(file, MimeTypeUtils.IMAGE_EXTENSION))
////        {
////            return error("文件格式不正确，请上传图片文件");
////        }
//
//        try {
//            // 1. 准备校徽存储目录
//            String badgePath = RuoYiConfig.getUploadPath() + "/university/badges";
//            File badgeDir = new File(badgePath);
//            if (!badgeDir.exists()) {
//                badgeDir.mkdirs(); // 递归创建目录
//                logger.info("创建校徽存储目录: " + badgeDir.getAbsolutePath());
//            }
//
//            // 2. 生成唯一文件名
//            String originalFileName = file.getOriginalFilename();
//            String fileExtension = "";
//            if (originalFileName != null && originalFileName.contains(".")) {
//                fileExtension = originalFileName.substring(originalFileName.lastIndexOf("."));
//            }
//            String newFileName = "university_badge_" + System.currentTimeMillis() + fileExtension;
//
//            // 3. 保存文件到本地
//            File targetFile = new File(badgeDir, newFileName);
//            file.transferTo(targetFile);
//
//            logger.info("校徽文件保存成功: " + targetFile.getAbsolutePath());
//
//            // 4. 返回访问路径
//            // 相对路径，便于前端访问
//            String relativePath = "/profile/university/badges/" + newFileName;
//
//            SysUniversity sysUniversity = sysUniversityService.selectSysUniversityById(id);
//            sysUniversity.setLogo(relativePath);
//            sysUniversityService.updateSysUniversity(sysUniversity);
//
//            AjaxResult ajax = AjaxResult.success();
//            ajax.put("imgUrl", relativePath);
//            ajax.put("fileName", newFileName);
//            ajax.put("filePath", relativePath); // 保存到数据库的路径
//            return ajax;
//
//        } catch (Exception e) {
//            logger.error("校徽上传失败", e);
//            return error("上传失败: " + e.getMessage());
//        }
//    }

    /**
     * 校徽上传（专门用于大学校徽）
     */
    @Transactional(rollbackFor = Exception.class)
    @ApiOperation("校徽上传")
    @PreAuthorize("@ss.hasPermi('system:university:edit')")
    @Log(title = "校徽上传", businessType = BusinessType.UPDATE)
    @PostMapping("/uploadBadge")
    public AjaxResult uploadBadge(@RequestParam("file") MultipartFile file, @RequestParam Long id) throws Exception
    {
        if (file.isEmpty())
        {
            return error("上传文件不能为空");
        }

//        // 验证文件类型
//        if (!FileUploadUtils.isAllowedExtension(file, MimeTypeUtils.IMAGE_EXTENSION))
//        {
//            return error("文件格式不正确，请上传图片文件");
//        }

        try {
//            // 1. 准备校徽存储目录
//            String badgePath = RuoYiConfig.getUploadPath() + "/university/badges";
//            File badgeDir = new File(badgePath);
//            if (!badgeDir.exists()) {
//                badgeDir.mkdirs(); // 递归创建目录
//                logger.info("创建校徽存储目录: " + badgeDir.getAbsolutePath());
//            }
//
//            // 2. 生成唯一文件名
//            String originalFileName = file.getOriginalFilename();
//            String fileExtension = "";
//            if (originalFileName != null && originalFileName.contains(".")) {
//                fileExtension = originalFileName.substring(originalFileName.lastIndexOf("."));
//            }
//            String newFileName = "university_badge_" + System.currentTimeMillis() + fileExtension;
//
//            // 3. 保存文件到本地
//            File targetFile = new File(badgeDir, newFileName);
//            file.transferTo(targetFile);
//
//            logger.info("校徽文件保存成功: " + targetFile.getAbsolutePath());
//
//            // 4. 返回访问路径
//            // 相对路径，便于前端访问
//            String relativePath = "/profile/university/badges/" + newFileName;

            String path = FileUploadUtils.upload(file);

            logger.info("校徽文件保存成功");

            SysUniversity sysUniversity = sysUniversityService.selectSysUniversityById(id);
            sysUniversity.setLogo(path);
            sysUniversityService.updateSysUniversity(sysUniversity);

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
     * 更新大学校徽
     */
    @ApiOperation("更新大学校徽")
    @PreAuthorize("@ss.hasPermi('system:university:edit')")
    @Log(title = "更新大学校徽", businessType = BusinessType.UPDATE)
    @PostMapping("/updateBadge/{universityId}")
    public AjaxResult updateUniversityBadge(
            @PathVariable Long universityId,
            @RequestParam("file") MultipartFile file) throws Exception
    {
        if (file.isEmpty()) {
            return error("上传文件不能为空");
        }

        // 获取大学信息
        SysUniversity university = sysUniversityService.selectSysUniversityById(universityId);
        if (university == null) {
            return error("大学信息不存在");
        }

        // 删除旧的校徽文件（如果有）
        if (StringUtils.isNotEmpty(university.getLogo())) {
            deleteBadgeFile(university.getLogo());
        }

        // 上传新校徽
        AjaxResult uploadResult = uploadBadge(file, universityId);
        if (!uploadResult.isSuccess()) {
            return uploadResult;
        }

        // 获取上传的文件路径
        String newBadgePath = (String) uploadResult.get("filePath");

        // 更新数据库中的校徽路径
        university.setLogo(newBadgePath);
        int result = sysUniversityService.updateSysUniversity(university);

        if (result > 0) {
            new Thread(() -> {
                // 发送消息
                SysMessage sysMessage = new SysMessage();
                sysMessage.setTitle(university.getName() + "更新校徽成功");
                sysMessage.setContent(university.getName() + "成功更新了校徽。");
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
     * 删除大学校徽
     */
    @ApiOperation("删除大学校徽")
    @PreAuthorize("@ss.hasPermi('system:university:edit')")
    @Log(title = "删除大学校徽", businessType = BusinessType.DELETE)
    @DeleteMapping("/deleteBadge/{universityId}")
    public AjaxResult deleteUniversityBadge(@PathVariable Long universityId)
    {
        try {
            SysUniversity university = sysUniversityService.selectSysUniversityById(universityId);
            if (university == null) {
                return error("大学信息不存在");
            }

            if (StringUtils.isEmpty(university.getLogo())) {
                return error("该大学没有校徽文件");
            }

            // 删除物理文件
            boolean fileDeleted = deleteBadgeFile(university.getLogo());

            // 更新数据库，清空校徽路径
            university.setLogo("");
            int result = sysUniversityService.updateSysUniversity(university);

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
     * 查询院校底下的所有直播间
     */
    @ApiOperation("查询院校底下的所有直播间")
    // @PreAuthorize("@ss.hasPermi('system:university:query')")
    @GetMapping("/liveRooms/{universityId}")
    public TableDataInfo getLiveRoomsByUniversityId(@PathVariable("universityId") Long universityId)
    {
        startPage();
        LiveRoom liveRoom = new LiveRoom();
        liveRoom.setUniversityId(universityId);
        List<LiveRoom> list = liveRoomService.selectLiveRoomList(liveRoom);
        return getDataTable(list);
    }
}
