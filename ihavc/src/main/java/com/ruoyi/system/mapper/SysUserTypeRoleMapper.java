package com.ruoyi.system.mapper;

import java.util.List;
import org.apache.ibatis.annotations.Param;
import com.ruoyi.system.domain.SysUserTypeRole;

/**
 * 用户类型与角色关联表 数据层
 * 
 * @author ruoyi
 */
public interface SysUserTypeRoleMapper
{
    /**
     * 通过用户类型查询角色ID列表
     * 
     * @param userType 用户类型
     * @return 角色ID列表
     */
    public List<Long> selectRoleIdsByUserType(String userType);

    /**
     * 通过角色ID查询用户类型列表
     * 
     * @param roleId 角色ID
     * @return 用户类型列表
     */
    public List<String> selectUserTypesByRoleId(Long roleId);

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
     * @param userTypeRoleList 用户类型角色列表
     * @return 结果
     */
    public int batchUserTypeRole(List<SysUserTypeRole> userTypeRoleList);

    /**
     * 删除用户类型和角色关联信息
     * 
     * @param userTypeRole 用户类型和角色关联信息
     * @return 结果
     */
    public int deleteUserTypeRoleInfo(SysUserTypeRole userTypeRole);

    /**
     * 批量删除用户类型和角色关联信息
     * 
     * @param userType 角色类型
     * @param roleIds 需要删除的角色ID数组
     * @return 结果
     */
    public int deleteUserTypeRoleInfos(@Param("userType") String userType, @Param("roleIds") Long[] roleIds);
}