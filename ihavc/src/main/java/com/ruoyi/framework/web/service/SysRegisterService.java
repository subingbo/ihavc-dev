package com.ruoyi.framework.web.service;

import com.ruoyi.common.core.domain.entity.SysDept;
import com.ruoyi.system.domain.SysCollege;
import com.ruoyi.system.domain.SysMiddleSchool;
import com.ruoyi.system.domain.SysUniversity;
import com.ruoyi.system.mapper.SysCollegeMapper;
import com.ruoyi.system.mapper.SysMiddleSchoolMapper;
import com.ruoyi.system.mapper.SysUniversityMapper;
import com.ruoyi.system.service.ISysDeptService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import com.ruoyi.common.constant.CacheConstants;
import com.ruoyi.common.constant.Constants;
import com.ruoyi.common.constant.UserConstants;
import com.ruoyi.common.core.domain.entity.SysUser;
import com.ruoyi.common.core.domain.model.RegisterBody;
import com.ruoyi.common.core.redis.RedisCache;
import com.ruoyi.common.exception.user.CaptchaException;
import com.ruoyi.common.exception.user.CaptchaExpireException;
import com.ruoyi.common.utils.DateUtils;
import com.ruoyi.common.utils.MessageUtils;
import com.ruoyi.common.utils.SecurityUtils;
import com.ruoyi.common.utils.StringUtils;
import com.ruoyi.framework.manager.AsyncManager;
import com.ruoyi.framework.manager.factory.AsyncFactory;
import com.ruoyi.system.service.ISysConfigService;
import com.ruoyi.system.service.ISysUserService;

import java.util.List;

/**
 * 注册校验方法
 * 
 * @author ruoyi
 */
@Component
public class SysRegisterService
{
    @Autowired
    private ISysUserService userService;

    @Autowired
    private ISysConfigService configService;

    @Autowired
    private RedisCache redisCache;

    @Autowired
    private ISysDeptService deptService;

    @Autowired
    private SysUniversityMapper sysUniversityMapper;

    @Autowired
    private SysCollegeMapper sysCollegeMapper;

    @Autowired
    private SysMiddleSchoolMapper sysMiddleSchoolMapper;

    /**
     * 注册
     */
    public String register(RegisterBody registerBody)
    {
        String msg = "", username = registerBody.getUsername(), password = registerBody.getPassword();
        SysUser sysUser = new SysUser();
        sysUser.setUserName(username);

        // 验证码开关
        boolean captchaEnabled = configService.selectCaptchaEnabled();
        if (captchaEnabled)
        {
            validateCaptcha(username, registerBody.getCode(), registerBody.getUuid());
        }

        if (StringUtils.isEmpty(username))
        {
            msg = "用户名不能为空";
        }
        else if (StringUtils.isEmpty(password))
        {
            msg = "用户密码不能为空";
        }
        else if (username.length() < UserConstants.USERNAME_MIN_LENGTH
                || username.length() > UserConstants.USERNAME_MAX_LENGTH)
        {
            msg = "账户长度必须在2到20个字符之间";
        }
        else if (password.length() < UserConstants.PASSWORD_MIN_LENGTH
                || password.length() > UserConstants.PASSWORD_MAX_LENGTH)
        {
            msg = "密码长度必须在5到20个字符之间";
        }
        else if (!userService.checkUserNameUnique(sysUser))
        {
            msg = "保存用户'" + username + "'失败，注册账号已存在";
        }
        else if (StringUtils.isEmpty(registerBody.getUserType()))
        {
            msg = "用户类型不能为空";
        }
        else if (!isValidUserType(registerBody.getUserType()))
        {
            msg = "用户类型不合法，必须为0-4之间";
        }
        else if (registerBody.getDeptId() != null)
        {
            // 判断部门ID是否在sys_dept表中存在
            SysDept dept = deptService.selectDeptById(registerBody.getDeptId());
            if (dept == null)
            {
                msg = "注册失败，所选部门不存在";
            }
            else
            {
                sysUser.setNickName(username);
                sysUser.setPwdUpdateDate(DateUtils.getNowDate());
                sysUser.setPassword(SecurityUtils.encryptPassword(password));
                sysUser.setDeptId(registerBody.getDeptId());
                sysUser.setUserType(registerBody.getUserType());

                boolean regFlag = userService.registerUser(sysUser);

                if (!regFlag)
                {
                    msg = "注册失败,请联系系统管理人员";
                }
                else
                {
                    AsyncManager.me().execute(AsyncFactory.recordLogininfor(username, Constants.REGISTER, MessageUtils.message("user.register.success")));
                }
            }
        }
        else
        {
            // 未提供部门ID的情况
            sysUser.setNickName(username);
            sysUser.setPwdUpdateDate(DateUtils.getNowDate());
            sysUser.setPassword(SecurityUtils.encryptPassword(password));
            sysUser.setUserType(registerBody.getUserType());

            String userType = registerBody.getUserType();
            if ("0".equals(userType))
            {
                // 高校用户
                if (StringUtils.isNotEmpty(registerBody.getDeptName()))
                {
                    // 检查高校是否已存在
                    SysUniversity queryUniversity = new SysUniversity();
                    queryUniversity.setName(registerBody.getDeptName());
                    List<SysUniversity> existingUniversities = sysUniversityMapper.selectSysUniversityList(queryUniversity);
                    
                    if (existingUniversities != null && !existingUniversities.isEmpty())
                    {
                        SysUniversity university = existingUniversities.get(0);
                        sysUser.setDeptId(university.getId());
                    }
                    else
                    {
                        SysUniversity university = new SysUniversity();
                        university.setName(registerBody.getDeptName());
                        university.setCreateBy(username);
                        sysUniversityMapper.insertSysUniversity(university);
                        // 获取新插入的高校ID
                        List<SysUniversity> newUniversities = sysUniversityMapper.selectSysUniversityList(queryUniversity);
                        if (newUniversities != null && !newUniversities.isEmpty())
                        {
                            sysUser.setDeptId(newUniversities.get(0).getId());
                        }
                    }
                }
            }
            else if ("1".equals(userType))
            {
                // 学院用户
                if (StringUtils.isNotEmpty(registerBody.getDeptName()))
                {
                    // 检查学院是否已存在
                    SysCollege queryCollege = new SysCollege();
                    queryCollege.setCollegeName(registerBody.getDeptName());
                    queryCollege.setUniversityId(registerBody.getUniversityId());
                    List<SysCollege> existingColleges = sysCollegeMapper.selectSysCollegeList(queryCollege);
                    
                    if (existingColleges != null && !existingColleges.isEmpty())
                    {
                        SysCollege college = existingColleges.get(0);
                        sysUser.setDeptId(college.getCollegeId());
                    }
                    else
                    {
                        SysCollege college = new SysCollege();
                        college.setCollegeName(registerBody.getDeptName());
                        college.setUniversityId(registerBody.getUniversityId());
                        college.setCreateBy(username);
                        sysCollegeMapper.insertSysCollege(college);
                        // 获取新插入的学院ID
                        List<SysCollege> newColleges = sysCollegeMapper.selectSysCollegeList(queryCollege);
                        if (newColleges != null && !newColleges.isEmpty())
                        {
                            sysUser.setDeptId(newColleges.get(0).getCollegeId());
                        }
                    }
                }
            }
            else if ("2".equals(userType))
            {
                // 中学用户
                if (StringUtils.isNotEmpty(registerBody.getDeptName()))
                {
                    // 检查中学是否已存在
                    SysMiddleSchool queryMiddleSchool = new SysMiddleSchool();
                    queryMiddleSchool.setName(registerBody.getDeptName());
                    List<SysMiddleSchool> existingMiddleSchools = sysMiddleSchoolMapper.selectSysMiddleSchoolList(queryMiddleSchool);
                    
                    if (existingMiddleSchools != null && !existingMiddleSchools.isEmpty())
                    {
                        SysMiddleSchool middleSchool = existingMiddleSchools.get(0);
                        sysUser.setDeptId(middleSchool.getId());
                    }
                    else
                    {
                        SysMiddleSchool middleSchool = new SysMiddleSchool();
                        middleSchool.setName(registerBody.getDeptName());
                        middleSchool.setCreateBy(username);
                        sysMiddleSchoolMapper.insertSysMiddleSchool(middleSchool);
                        // 获取新插入的中学ID
                        List<SysMiddleSchool> newMiddleSchools = sysMiddleSchoolMapper.selectSysMiddleSchoolList(queryMiddleSchool);
                        if (newMiddleSchools != null && !newMiddleSchools.isEmpty())
                        {
                            sysUser.setDeptId(newMiddleSchools.get(0).getId());
                        }
                    }
                }
            }

            boolean regFlag = userService.registerUser(sysUser);

            if (!regFlag)
            {
                msg = "注册失败,请联系系统管理人员";
            }
            else
            {
                AsyncManager.me().execute(AsyncFactory.recordLogininfor(username, Constants.REGISTER, MessageUtils.message("user.register.success")));
            }
        }
        return msg;
    }

    /**
     * 校验用户类型是否合法
     * @param userType 用户类型（0高校用户，1学院用户，2中学用户，3个人用户，4资料审核员）
     * @return 是否合法
     */
    private boolean isValidUserType(String userType)
    {
        return "0".equals(userType) || "1".equals(userType) || "2".equals(userType) 
                || "3".equals(userType) || "4".equals(userType);
    }

    /**
     * 校验验证码
     * 
     * @param username 用户名
     * @param code 验证码
     * @param uuid 唯一标识
     * @return 结果
     */
    public void validateCaptcha(String username, String code, String uuid)
    {
        String verifyKey = CacheConstants.CAPTCHA_CODE_KEY + StringUtils.nvl(uuid, "");
        String captcha = redisCache.getCacheObject(verifyKey);
        redisCache.deleteObject(verifyKey);
        if (captcha == null)
        {
            throw new CaptchaExpireException();
        }
        if (!code.equalsIgnoreCase(captcha))
        {
            throw new CaptchaException();
        }
    }
}
