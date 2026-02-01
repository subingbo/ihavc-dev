package com.ruoyi.system.controller;

import java.util.ArrayList;
import java.util.List;
import javax.servlet.http.HttpServletResponse;

import com.ruoyi.common.config.RuoYiConfig;
import com.ruoyi.common.core.domain.entity.SysUser;
import com.ruoyi.common.utils.file.FileUploadUtils;
import com.ruoyi.system.service.ISysUserService;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;
import com.ruoyi.common.annotation.Log;
import com.ruoyi.common.core.controller.BaseController;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.common.enums.BusinessType;
import com.ruoyi.system.domain.SysCertification;
import com.ruoyi.system.service.ISysCertificationService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;
import org.springframework.web.multipart.MultipartFile;

/**
 * 认证资料Controller
 * 
 * @author ruoyi
 * @date 2025-12-21
 */
@Api(tags = "认证资料管理")
@RestController
@RequestMapping("/system/certification")
public class SysCertificationController extends BaseController
{
    private static final Logger logger = LoggerFactory.getLogger(SysCertificationController.class);

    @Autowired
    private ISysCertificationService sysCertificationService;

    @Autowired
    private ISysUserService sysUserService;

    /**
     * 查询认证资料列表
     */
    @ApiOperation("查询认证资料列表")
//    @PreAuthorize("@ss.hasPermi('system:certification:list')")
    @GetMapping("/list")
    public TableDataInfo list(SysCertification sysCertification)
    {
        startPage();
        List<SysCertification> list = sysCertificationService.selectSysCertificationList(sysCertification);
        return getDataTable(list);
    }

    /**
     * 导出认证资料列表
     */
    @ApiOperation("导出认证资料列表")
    @PreAuthorize("@ss.hasPermi('system:certification:export')")
    @Log(title = "认证资料", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, SysCertification sysCertification)
    {
        List<SysCertification> list = sysCertificationService.selectSysCertificationList(sysCertification);
        ExcelUtil<SysCertification> util = new ExcelUtil<SysCertification>(SysCertification.class);
        util.exportExcel(response, list, "认证资料数据");
    }

    /**
     * 获取认证资料详细信息
     */
    @ApiOperation("获取认证资料详细信息")
    @PreAuthorize("@ss.hasPermi('system:certification:query')")
    @GetMapping(value = "/{certId}")
    public AjaxResult getInfo(@PathVariable("certId") Long certId)
    {
        return success(sysCertificationService.selectSysCertificationByCertId(certId));
    }

    /**
     * 新增认证资料
     */
    @Transactional(rollbackFor = Exception.class)
    @ApiOperation("新增认证资料")
    @PreAuthorize("@ss.hasPermi('system:certification:add')")
    @Log(title = "认证资料", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestParam("files") List<MultipartFile> files,
                          @RequestParam Long messageId,
                          @RequestParam(required = false) String toDept,
                          @RequestParam(required = false) String uploadUser,
                          @RequestParam(required = false) Long uploadUserId) throws Exception
    {
        if (files == null || files.isEmpty())
        {
            return error("上传文件不能为空");
        }

        // 检查该用户是否已上传过认证资料
        if (uploadUserId != null)
        {
            SysCertification queryCert = new SysCertification();
            queryCert.setUploadUserId(uploadUserId);
            List<SysCertification> existingCerts = sysCertificationService.selectSysCertificationList(queryCert);
            if (existingCerts != null && !existingCerts.isEmpty())
            {
                return error("您的认证资料正在审核中，请勿重复提交");
            }
        }

        try {
            // 使用认证资料目录
            String certificationPath = RuoYiConfig.getCertificationPath();
            List<SysCertification> certifications = new ArrayList<>();

            for (MultipartFile file : files) {
                if (file.isEmpty()) {
                    continue;
                }
                String path = FileUploadUtils.upload(certificationPath, file);
                logger.info("认证资料文件保存成功: {}", path);

                // 创建认证资料对象
                SysCertification sysCertification = new SysCertification();
                sysCertification.setMessageId(messageId);
                sysCertification.setCertName(file.getOriginalFilename());
                sysCertification.setFilePath(path);
                sysCertification.setFileType(FileUploadUtils.getExtension(file));
                sysCertification.setToDept(toDept);
                sysCertification.setUploadUser(uploadUser);
                sysCertification.setUploadUserId(uploadUserId);

                // 保存到数据库
                sysCertificationService.insertSysCertification(sysCertification);
                SysUser user = new SysUser();
                user.setUserId(uploadUserId);
                user.setPermission("2");
                sysUserService.updateUserProfile(user);

                certifications.add(sysCertification);
            }

            if (certifications.isEmpty()) {
                return error("没有有效的文件被上传");
            }

            return success(certifications);

        } catch (Exception e) {
            logger.error("认证资料上传失败", e);
            return error("上传失败: " + e.getMessage());
        }
    }

    /**
     * 修改认证资料
     */
    @ApiOperation("修改认证资料")
//    @PreAuthorize("@ss.hasPermi('system:certification:edit')")
    @Log(title = "认证资料", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody SysCertification sysCertification)
    {
        return toAjax(sysCertificationService.updateSysCertification(sysCertification));
    }

    /**
     * 删除认证资料
     */
    @ApiOperation("删除认证资料")
    @PreAuthorize("@ss.hasPermi('system:certification:remove')")
    @Log(title = "认证资料", businessType = BusinessType.DELETE)
	@DeleteMapping("/{certIds}")
    public AjaxResult remove(@PathVariable Long[] certIds)
    {
        return toAjax(sysCertificationService.deleteSysCertificationByCertIds(certIds));
    }
}
