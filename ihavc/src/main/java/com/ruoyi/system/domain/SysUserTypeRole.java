package com.ruoyi.system.domain;

import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;

/**
 * 用户类型与角色关联表 sys_user_type_role
 * 
 * @author ruoyi
 */
public class SysUserTypeRole
{
    /** 用户类型 */
    private String userType;
    
    /** 角色ID */
    private Long roleId;

    public String getUserType()
    {
        return userType;
    }

    public void setUserType(String userType)
    {
        this.userType = userType;
    }

    public Long getRoleId()
    {
        return roleId;
    }

    public void setRoleId(Long roleId)
    {
        this.roleId = roleId;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("userType", getUserType())
            .append("roleId", getRoleId())
            .toString();
    }
}