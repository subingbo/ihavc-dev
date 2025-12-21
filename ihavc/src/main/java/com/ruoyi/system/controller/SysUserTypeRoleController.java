package com.ruoyi.system.controller;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.ruoyi.common.annotation.Log;
import com.ruoyi.common.core.controller.BaseController;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.common.core.page.TableDataInfo;
import com.ruoyi.common.enums.BusinessType;
import com.ruoyi.common.utils.StringUtils;
import com.ruoyi.system.domain.SysUserTypeRole;
import com.ruoyi.system.service.ISysUserTypeRoleService;

/**
 * 用户类型与角色关联信息 控制器
 * 
 * @author ruoyi
 */
@RestController
@RequestMapping("/system/userTypeRole")
public class SysUserTypeRoleController extends BaseController
{
    @Autowired
    private ISysUserTypeRoleService userTypeRoleService;

    /**
     * 查询用户类型与角色关联列表
     */
    @PreAuthorize("@ss.hasPermi('system:userTypeRole:list')")
    @GetMapping("/list")
    public TableDataInfo list(SysUserTypeRole userTypeRole)
    {
        startPage();
        List<SysUserTypeRole> list = userTypeRoleService.selectUserTypeRoleList(userTypeRole);
        return getDataTable(list);
    }

    /**
     * 获取用户类型与角色关联详细信息
     */
    @PreAuthorize("@ss.hasPermi('system:userTypeRole:query')")
    @GetMapping(value = "/{userType}/{roleId}")
    public AjaxResult getInfo(@PathVariable("userType") String userType, @PathVariable("roleId") Long roleId)
    {
        SysUserTypeRole userTypeRole = new SysUserTypeRole();
        userTypeRole.setUserType(userType);
        userTypeRole.setRoleId(roleId);
        return AjaxResult.success(userTypeRole);
    }

    /**
     * 新增用户类型与角色关联
     */
    @PreAuthorize("@ss.hasPermi('system:userTypeRole:add')")
    @Log(title = "用户类型与角色关联", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody SysUserTypeRole userTypeRole)
    {
        return toAjax(userTypeRoleService.insertUserTypeRole(userTypeRole.getUserType(), new Long[]{userTypeRole.getRoleId()}));
    }

    /**
     * 批量新增用户类型与角色关联
     */
    @PreAuthorize("@ss.hasPermi('system:userTypeRole:add')")
    @Log(title = "用户类型与角色关联", businessType = BusinessType.INSERT)
    @PostMapping("/batch")
    public AjaxResult addBatch(String userType, @RequestBody List<Long> roleIds)
    {
        if (StringUtils.isEmpty(userType) || roleIds == null || roleIds.isEmpty()) {
            return AjaxResult.error("参数不能为空");
        }
        return toAjax(userTypeRoleService.insertUserTypeRole(userType, roleIds.toArray(new Long[0])));
    }

    /**
     * 删除用户类型与角色关联
     */
    @PreAuthorize("@ss.hasPermi('system:userTypeRole:remove')")
    @Log(title = "用户类型与角色关联", businessType = BusinessType.DELETE)
    @DeleteMapping("/{userType}/{roleId}")
    public AjaxResult remove(@PathVariable("userType") String userType, @PathVariable("roleId") Long roleId)
    {
        SysUserTypeRole userTypeRole = new SysUserTypeRole();
        userTypeRole.setUserType(userType);
        userTypeRole.setRoleId(roleId);
        return toAjax(userTypeRoleService.deleteUserTypeRoleInfo(userTypeRole));
    }

    /**
     * 批量删除用户类型与角色关联
     */
    @PreAuthorize("@ss.hasPermi('system:userTypeRole:remove')")
    @Log(title = "用户类型与角色关联", businessType = BusinessType.DELETE)
    @DeleteMapping("/batch/{userType}")
    public AjaxResult removeBatch(@PathVariable("userType") String userType, @RequestBody List<Long> roleIds)
    {
        if (StringUtils.isEmpty(userType) || roleIds == null || roleIds.isEmpty()) {
            return AjaxResult.error("参数不能为空");
        }
        return toAjax(userTypeRoleService.deleteUserTypeRoleInfos(userType, roleIds.toArray(new Long[0])));
    }
}