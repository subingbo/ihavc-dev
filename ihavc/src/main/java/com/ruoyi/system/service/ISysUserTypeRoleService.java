package com.ruoyi.system.service;

import java.util.List;
import java.util.Set;
import com.ruoyi.system.domain.SysUserTypeRole;

/**
 * 用户类型与角色关联信息 服务层
 * 
 * @author ruoyi
 */
public interface ISysUserTypeRoleService
{
    /**
     * 通过用户类型查询角色ID列表
     * 
     * @param userType 用户类型
     * @return 角色ID列表
     */
    public List<Long> selectRoleIdsByUserType(String userType);

    /**
     * 通过用户类型查询角色权限列表
     * 
     * @param userType 用户类型
     * @return 角色权限列表
     */
    public Set<String> selectRolePermissionByUserType(String userType);

    /**
     * 查询用户类型与角色关联列表
     * 
     * @param userTypeRole 用户类型与角色关联信息
     * @return 用户类型与角色关联列表
     */
    public List<SysUserTypeRole> selectUserTypeRoleList(SysUserTypeRole userTypeRole);

    /**
     * 批量新增用户类型角色信息
     * 
     * @param userType 用户类型
     * @param roleIds 角色ID数组
     * @return 结果
     */
    public int insertUserTypeRole(String userType, Long[] roleIds);

    /**
     * 删除用户类型和角色关联信息
     * 
     * @param userTypeRole 用户类型和角色关联信息
     * @return 结果
     */
    public int deleteUserTypeRoleInfo(SysUserTypeRole userTypeRole);

    /**
     * 批量取消授权用户类型角色
     * 
     * @param userType 用户类型
     * @param roleIds 需要删除的角色ID数组
     * @return 结果
     */
    public int deleteUserTypeRoleInfos(String userType, Long[] roleIds);
}