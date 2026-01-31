package com.ruoyi.common.core.domain.model;

/**
 * 用户注册对象
 * 
 * @author ruoyi
 */
public class RegisterBody extends LoginBody
{
    /**
     * 部门ID
     */
    private Long deptId;

    /**
     * 用户类型（0高校用户，1学院用户，2中学用户，3个人用户，4资料审核员）
     */
    private String userType;

    /**
     * 机构名称（高校名称/学院名称/中学名称）
     */
    private String deptName;

    /**
     * 所属高校ID（学院用户注册时使用）
     */
    private Long universityId;

    /**
     * 所属高校（学院用户注册时使用）
     */
    private String universityName;

    /*
    * 用户手机号码
    * */
    private String phoneNumber;

    public Long getDeptId()
    {
        return deptId;
    }

    public void setDeptId(Long deptId)
    {
        this.deptId = deptId;
    }

    public String getUserType()
    {
        return userType;
    }

    public void setUserType(String userType)
    {
        this.userType = userType;
    }

    public String getDeptName()
    {
        return deptName;
    }

    public void setDeptName(String deptName)
    {
        this.deptName = deptName;
    }

    public Long getUniversityId()
    {
        return universityId;
    }

    public void setUniversityId(Long universityId)
    {
        this.universityId = universityId;
    }

    public String getUniversityName() {
        return universityName;
    }

    public void setUniversityName(String universityName) {
        this.universityName = universityName;
    }

    public String getPhoneNumber() {
        return phoneNumber;
    }

    public void setPhoneNumber(String phoneNumber) {
        this.phoneNumber = phoneNumber;
    }
}
