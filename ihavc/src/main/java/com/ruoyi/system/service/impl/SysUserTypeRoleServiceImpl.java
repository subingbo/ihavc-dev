package com.ruoyi.system.service.impl;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import com.ruoyi.common.core.domain.entity.SysRole;
import com.ruoyi.common.utils.StringUtils;
import com.ruoyi.system.domain.SysUserTypeRole;
import com.ruoyi.system.mapper.SysUserTypeRoleMapper;
import com.ruoyi.system.service.ISysRoleService;
import com.ruoyi.system.service.ISysUserTypeRoleService;

/**
 * 用户类型与角色关联信息 服务层处理
 * 
 * @author ruoyi
 */
@Service
public class SysUserTypeRoleServiceImpl implements ISysUserTypeRoleService
{
    @Autowired
    private SysUserTypeRoleMapper userTypeRoleMapper;

    @Autowired
    private ISysRoleService roleService;

    /**
     * 通过用户类型查询角色ID列表
     * 
     * @param userType 用户类型
     * @return 角色ID列表
     */
    @Override
    public List<Long> selectRoleIdsByUserType(String userType)
    {
        return userTypeRoleMapper.selectRoleIdsByUserType(userType);
    }

    /**
     * 通过用户类型查询角色权限列表
     * 
     * @param userType 用户类型
     * @return 角色权限列表
     */
    @Override
    public Set<String> selectRolePermissionByUserType(String userType)
    {
        List<Long> roleIds = userTypeRoleMapper.selectRoleIdsByUserType(userType);
        Set<String> rolePermissions = new HashSet<>();
        for (Long roleId : roleIds)
        {
            // 通过角色ID查询角色信息，然后获取角色权限字符串
            SysRole role = roleService.selectRoleById(roleId);
            if (role != null) {
                rolePermissions.add(role.getRoleKey());
            }
        }
        return rolePermissions;
    }

    /**
     * 查询用户类型与角色关联列表
     * 
     * @param userTypeRole 用户类型与角色关联信息
     * @return 用户类型与角色关联列表
     */
    @Override
    public List<SysUserTypeRole> selectUserTypeRoleList(SysUserTypeRole userTypeRole)
    {
        return userTypeRoleMapper.selectUserTypeRoleList(userTypeRole);
    }

    /**
     * 批量新增用户类型角色信息
     * 
     * @param userType 用户类型
     * @param roleIds 角色ID数组
     * @return 结果
     */
    @Override
    @Transactional
    public int insertUserTypeRole(String userType, Long[] roleIds)
    {
        int rows = 1;
        // 新增用户类型与角色管理
        List<SysUserTypeRole> list = new ArrayList<>();
        for (Long roleId : roleIds)
        {
            SysUserTypeRole utr = new SysUserTypeRole();
            utr.setUserType(userType);
            utr.setRoleId(roleId);
            list.add(utr);
        }
        if (list.size() > 0)
        {
            rows = userTypeRoleMapper.batchUserTypeRole(list);
        }
        return rows;
    }

    /**
     * 删除用户类型和角色关联信息
     * 
     * @param userTypeRole 用户类型和角色关联信息
     * @return 结果
     */
    @Override
    public int deleteUserTypeRoleInfo(SysUserTypeRole userTypeRole)
    {
        return userTypeRoleMapper.deleteUserTypeRoleInfo(userTypeRole);
    }

    /**
     * 批量取消授权用户类型角色
     * 
     * @param userType 用户类型
     * @param roleIds 需要删除的角色ID数组
     * @return 结果
     */
    @Override
    public int deleteUserTypeRoleInfos(String userType, Long[] roleIds)
    {
        return userTypeRoleMapper.deleteUserTypeRoleInfos(userType, roleIds);
    }
}