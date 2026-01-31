package com.ruoyi.system.controller;

import com.ruoyi.common.constant.Constants;
import com.ruoyi.common.core.domain.model.LoginUser;
import com.ruoyi.common.utils.uuid.IdUtils;
import com.ruoyi.system.domain.SysCollege;
import com.ruoyi.system.domain.SysMiddleSchool;
import com.ruoyi.system.domain.SysUniversity;
import com.ruoyi.system.mapper.SysCollegeMapper;
import com.ruoyi.system.mapper.SysMiddleSchoolMapper;
import com.ruoyi.system.mapper.SysUniversityMapper;
import com.ruoyi.system.service.ISysCollegeService;
import com.ruoyi.system.service.ISysMiddleSchoolService;
import com.ruoyi.system.service.ISysUniversityService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RestController;
import com.ruoyi.common.core.controller.BaseController;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.common.core.domain.model.RegisterBody;
import com.ruoyi.common.utils.StringUtils;
import com.ruoyi.framework.web.service.SysRegisterService;
import com.ruoyi.system.service.ISysConfigService;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 注册验证
 * 
 * @author ruoyi
 */
@RestController
public class SysRegisterController extends BaseController
{
    @Autowired
    private SysRegisterService registerService;

    @Autowired
    private ISysConfigService configService;

    @Autowired
    private ISysUniversityService sysUniversityService;

    @Autowired
    private ISysCollegeService sysCollegeService;

    @Autowired
    private ISysMiddleSchoolService sysMiddleSchoolService;

    @PostMapping("/register")
    public AjaxResult register(@RequestBody RegisterBody user)
    {
        if (!("true".equals(configService.selectConfigByKey("sys.account.registerUser"))))
        {
            return error("当前系统没有开启注册功能！");
        }
        return registerService.register(user);

//        if (StringUtils.isEmpty(msg))
//        {
//            String userType = user.getUserType();
//            if ("0".equals(userType))
//            {
//                // 高校用户
//                if (StringUtils.isNotEmpty(user.getDeptName()))
//                {
//                    // 检查高校是否已存在
//                    SysUniversity queryUniversity = new SysUniversity();
//                    queryUniversity.setName(user.getDeptName());
//                    List<SysUniversity> existingUniversities = sysUniversityService.selectSysUniversityList(queryUniversity);
//
//                    if (existingUniversities == null || existingUniversities.isEmpty())
//                    {
//                        SysUniversity university = new SysUniversity();
//                        university.setName(user.getDeptName());
//                        university.setCreateBy(user.getUsername());
//                        sysUniversityService.insertSysUniversity(university);
//                    }
//                }
//            }
//            else if ("1".equals(userType))
//            {
//                // 学院用户
//                if (StringUtils.isNotEmpty(user.getDeptName()))
//                {
//                    // 检查学院是否已存在
//                    SysCollege queryCollege = new SysCollege();
//                    queryCollege.setCollegeName(user.getDeptName());
//                    queryCollege.setUniversityId(user.getUniversityId());
//                    List<SysCollege> existingColleges = sysCollegeService.selectSysCollegeList(queryCollege);
//
//                    if (existingColleges == null || existingColleges.isEmpty())
//                    {
//                        SysCollege college = new SysCollege();
//                        college.setCollegeName(user.getDeptName());
//                        college.setUniversityId(user.getUniversityId());
//                        college.setCreateBy(user.getUsername());
//                        sysCollegeService.insertSysCollege(college);
//                    }
//                }
//            }else if ("2".equals(userType))
//            {
//                // 中学用户
//                if (StringUtils.isNotEmpty(user.getDeptName()))
//                {
//                    // 检查中学是否已存在
//                    SysMiddleSchool queryMiddleSchool = new SysMiddleSchool();
//                    queryMiddleSchool.setName(user.getDeptName());
//                    List<SysMiddleSchool> existingMiddleSchools = sysMiddleSchoolService.selectSysMiddleSchoolList(queryMiddleSchool);
//
//                    if (existingMiddleSchools == null || existingMiddleSchools.isEmpty())
//                    {
//                        SysMiddleSchool middleSchool = new SysMiddleSchool();
//                        middleSchool.setName(user.getDeptName());
//                        middleSchool.setCreateBy(user.getUsername());
//                        sysMiddleSchoolService.insertSysMiddleSchool(middleSchool);
//                    }
//                }
//            }
//        }
    }
}