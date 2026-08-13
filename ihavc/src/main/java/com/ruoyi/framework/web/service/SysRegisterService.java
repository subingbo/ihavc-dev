package com.ruoyi.framework.web.service;

import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.common.core.domain.entity.SysDept;
import com.ruoyi.system.domain.SysCollege;
import com.ruoyi.system.domain.SysMiddleSchool;
import com.ruoyi.system.domain.SysUniversity;
import com.ruoyi.system.mapper.SysCollegeMapper;
import com.ruoyi.system.mapper.SysMiddleSchoolMapper;
import com.ruoyi.system.mapper.SysUniversityMapper;
import com.ruoyi.system.service.*;
import org.aspectj.weaver.loadtime.Aj;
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
    private ISysUniversityService sysUniversityService;

    @Autowired
    private ISysCollegeService sysCollegeService;

    @Autowired
    private ISysMiddleSchoolService sysMiddleSchoolService;

    @Autowired
    private ISysUserTypeRoleService userTypeRoleService;

    /**
     * 注册
     */
    public AjaxResult register(RegisterBody registerBody)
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
                    assignRolesByUserType(sysUser);
                    AsyncManager.me().execute(AsyncFactory.recordLogininfor(username, Constants.REGISTER, MessageUtils.message("user.register.success")));
                }
            }
        }
        else
        {
            // 未提供部门ID的情况，根据userType查询相应机构表获取ID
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
                    SysUniversity queryUniversity = new SysUniversity();
                    queryUniversity.setName(registerBody.getDeptName());
                    List<SysUniversity> universities = sysUniversityService.selectSysUniversityList(queryUniversity);
                    if (universities != null && !universities.isEmpty())
                    {
                        sysUser.setDeptId(universities.get(0).getId());
                    }else if (universities == null){
                        msg = "注册失败，所选高校不存在";
                        return AjaxResult.error(msg);
                    }
                }
            }
            else if ("1".equals(userType))
            {
                // 学院用户
                if (StringUtils.isNotEmpty(registerBody.getDeptName()))
                {
                    SysCollege queryCollege = new SysCollege();
                    queryCollege.setCollegeName(registerBody.getDeptName());
                    queryCollege.setUniversityId(registerBody.getUniversityId());
                    List<SysCollege> colleges = sysCollegeService.selectSysCollegeList(queryCollege);
                    if (colleges != null && !colleges.isEmpty())
                    {
                        sysUser.setDeptId(colleges.get(0).getCollegeId());
                    }else if (colleges == null){
                        msg = "注册失败，所选学院不存在";
                        return AjaxResult.error(msg);
                    }
                }
            }
            else if ("2".equals(userType))
            {
                // 中学用户
                if (StringUtils.isNotEmpty(registerBody.getDeptName()))
                {
                    SysMiddleSchool queryMiddleSchool = new SysMiddleSchool();
                    queryMiddleSchool.setName(registerBody.getDeptName());
                    List<SysMiddleSchool> middleSchools = sysMiddleSchoolService.selectSysMiddleSchoolList(queryMiddleSchool);
                    if (middleSchools != null && !middleSchools.isEmpty())
                    {
                        sysUser.setDeptId(middleSchools.get(0).getId());
                    }else if (middleSchools == null){
                        msg = "注册失败，所选中学不存在";
                        return AjaxResult.error(msg);
                    }
                }
            }

            boolean regFlag = userService.registerUser(sysUser);

            if (!regFlag)
            {
                msg = "注册失败,请联系系统管理人员";
                return AjaxResult.error(msg);
            }
            else
            {
                assignRolesByUserType(sysUser);
                AsyncManager.me().execute(AsyncFactory.recordLogininfor(username, Constants.REGISTER, MessageUtils.message("user.register.success")));
            }
        }
        msg = "注册成功";
        return AjaxResult.success(msg);
    }

//    public AjaxResult register(RegisterBody registerBody)
//    {
//        String msg = "";
//        String username = registerBody.getUsername();
//
//        String password = registerBody.getPassword();
//        SysUser sysUser = new SysUser();
//        sysUser.setUserName(registerBody.getDeptName());
//        sysUser.setNickName(registerBody.getDeptName());
//        sysUser.setUserType(registerBody.getUserType());
//        sysUser.setPhonenumber(registerBody.getPhoneNumber());
//        sysUser.setPassword(SecurityUtils.encryptPassword(registerBody.getPassword()));
//
//        // 验证码开关
//        boolean captchaEnabled = configService.selectCaptchaEnabled();
//        if (captchaEnabled)
//        {
//            validateCaptcha(username, registerBody.getCode(), registerBody.getUuid());
//        }
//
//        if (StringUtils.isEmpty(username))
//        {
//            msg = "用户名不能为空";
//        }
//        else if (StringUtils.isEmpty(password))
//        {
//            msg = "用户密码不能为空";
//        }
//        else if (username.length() < UserConstants.USERNAME_MIN_LENGTH
//                || username.length() > UserConstants.USERNAME_MAX_LENGTH)
//        {
//            msg = "账户长度必须在2到20个字符之间";
//        }
//        else if (password.length() < UserConstants.PASSWORD_MIN_LENGTH
//                || password.length() > UserConstants.PASSWORD_MAX_LENGTH)
//        {
//            msg = "密码长度必须在5到20个字符之间";
//        }
//        else if (!userService.checkUserNameUnique(sysUser))
//        {
//            msg = "操作失败，注册账号已存在";
//        }
//        else if (StringUtils.isEmpty(registerBody.getUserType()))
//        {
//            msg = "用户类型不能为空";
//        }
//        else if (!isValidUserType(registerBody.getUserType()))
//        {
//            msg = "用户类型不合法，必须为0-4之间";
//        }
//        else
//        {
//            String userType = registerBody.getUserType();
//            switch (userType) {
//                // 高校用户
//                case "0" -> {
//                    SysUniversity university = new SysUniversity();
//                    university.setName(sysUser.getUserName());
//                    List<SysUniversity> universitys = sysUniversityService.selectSysUniversityList(university);
//                    if (universitys.size() > 1) {
//                        return AjaxResult.error("该高校已注册");
//                    }
////                    sysUniversityService.insertSysUniversity(university);
//
//                    sysUser.setDeptId(universitys.get(0).getId());
//                }
//                // 学院用户
//                case "1" -> {
//                    SysCollege college = new SysCollege();
//                    SysUniversity sysUniversity = new SysUniversity();
//
//                    sysUniversity.setName(registerBody.getUniversityName());
//
//                    college.setCollegeName(sysUser.getUserName());
//
//                    List<SysUniversity> sysUniversities = sysUniversityService.selectSysUniversityList(sysUniversity);
//
//                    college.setUniversityId(sysUniversities.get(0).getId());
//
//                    List<SysCollege> colleges = sysCollegeService.selectSysCollegeList(college);
//
//                    if (colleges.size() > 1) {
//                        return AjaxResult.error("该学院已注册");
//                    }
////                    sysCollegeService.insertSysCollege(college);
//
//                    sysUser.setDeptId(colleges.get(0).getCollegeId());
//                }
//                case "2" -> {
//                    SysMiddleSchool middleSchool = new SysMiddleSchool();
//                    middleSchool.setName(sysUser.getUserName());
//
//                    List<SysMiddleSchool> middleSchools = sysMiddleSchoolService.selectSysMiddleSchoolList(middleSchool);
//
//                    if (middleSchools.size() > 1) {
//                        return AjaxResult.error("该中学已注册");
//                    }
//
//                    sysUser.setDeptId(middleSchools.get(0).getId());
//
//                }
//                default -> {
//                }
//                // 其他用户
//            }
//            if (userService.registerUser(sysUser)) {
//                msg = "注册成功";
//                return AjaxResult.success(msg);
//            }
//            AsyncManager.me().execute(AsyncFactory.recordLogininfor(username, Constants.REGISTER, MessageUtils.message("user.register.success")));
//        }
//        return AjaxResult.error(msg);
//    }

    private void assignRolesByUserType(SysUser sysUser)
    {
        if (sysUser == null || sysUser.getUserId() == null || StringUtils.isEmpty(sysUser.getUserType()))
        {
            return;
        }
        List<Long> roleIds = userTypeRoleService.selectRoleIdsByUserType(sysUser.getUserType());
        if (roleIds != null && !roleIds.isEmpty())
        {
            userService.insertUserAuth(sysUser.getUserId(), roleIds.toArray(new Long[0]));
        }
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
