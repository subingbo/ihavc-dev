package com.ruoyi.system.controller;

import java.io.File;
import java.util.List;
import javax.servlet.http.HttpServletResponse;

import com.ruoyi.common.config.RuoYiConfig;
import com.ruoyi.common.core.domain.model.LoginUser;
import com.ruoyi.common.utils.StringUtils;
import com.ruoyi.common.utils.file.FileUploadUtils;
import com.ruoyi.common.utils.file.FileUtils;
import com.ruoyi.common.utils.file.MimeTypeUtils;
import com.ruoyi.framework.web.service.TokenService;
import com.ruoyi.system.domain.SysMessage;
import com.ruoyi.system.domain.SysCollege;
import com.ruoyi.system.domain.SysMiddleSchool;
import com.ruoyi.system.domain.SysLectureLives;
import com.ruoyi.system.domain.SysUniversityTeacher;
import com.ruoyi.system.domain.SysLiveTeacher;
import com.ruoyi.system.domain.vo.SysUniversityVo;
import com.ruoyi.system.domain.vo.LectureSignUpVo;
import com.ruoyi.system.mapper.SysCollegeMapper;
import com.ruoyi.system.mapper.SysMiddleSchoolMapper;
import com.ruoyi.system.mapper.SysUniversityMapper;
import com.ruoyi.system.mapper.SysLiveTeacherMapper;
import com.ruoyi.system.service.*;
import com.ruoyi.system.domain.LiveRoom;
import com.ruoyi.system.domain.SysMidshcoolLecture;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;
import com.ruoyi.common.annotation.Log;
import com.ruoyi.common.core.controller.BaseController;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.common.enums.BusinessType;
import com.ruoyi.system.domain.SysUniversity;
import com.ruoyi.common.core.domain.entity.SysUser;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;
import org.springframework.web.multipart.MultipartFile;

/**
 * 大学信息Controller
 * 
 * @author subingbo
 * @date 2025-10-24
 */
@Api(tags = "大学信息管理")
@RestController
@RequestMapping("/system/university")
public class SysUniversityController extends BaseController
{
    @Autowired
    private ISysUniversityService sysUniversityService;

    @Autowired
    private ILiveRoomService liveRoomService;

    @Autowired
    private ISysMessageService sysMessageService;

    @Autowired
    private ISysMidshcoolLectureService sysMidshcoolLectureService;

    @Autowired
    private SysUniversityMapper sysUniversityMapper;

    @Autowired
    private SysCollegeMapper sysCollegeMapper;

    @Autowired
    private SysMiddleSchoolMapper sysMiddleSchoolMapper;

    @Autowired
    private ISysLectureLivesService sysLectureLivesService;

    @Autowired
    private ISysUniversityTeacherService sysUniversityTeacherService;

    @Autowired
    private SysLiveTeacherMapper sysLiveTeacherMapper;


    /**
     * 查询大学信息列表
     */
    @ApiOperation("查询大学信息列表")
    @PreAuthorize("@ss.hasPermi('system:university:list')")
    @GetMapping("/list")
    public TableDataInfo list(SysUniversity sysUniversity)
    {
        startPage();
        List<SysUniversity> list = sysUniversityService.selectSysUniversityList(sysUniversity);
        return getDataTable(list);
    }

    /**
     * 导出大学信息列表
     */
    @ApiOperation("导出大学信息列表")
    @PreAuthorize("@ss.hasPermi('system:university:export')")
    @Log(title = "大学信息", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, SysUniversity sysUniversity)
    {
        List<SysUniversity> list = sysUniversityService.selectSysUniversityList(sysUniversity);
        ExcelUtil<SysUniversity> util = new ExcelUtil<SysUniversity>(SysUniversity.class);
        util.exportExcel(response, list, "大学信息数据");
    }

    /**
     * 获取大学信息详细信息
     */
    @ApiOperation("获取大学信息详细信息")
    @PreAuthorize("@ss.hasPermi('system:university:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(sysUniversityService.selectSysUniversityById(id));
    }

    /**
     * 获取所有院校信息
     */
    @ApiOperation("获取所有院校信息")
    @PreAuthorize("@ss.hasPermi('system:university:query')")
    @GetMapping("/getAllInfo")
    public AjaxResult getAllInfo()
    {
        startPage();
        List<SysUniversity> universities = sysUniversityService.selectSysUniversityList(new SysUniversity());
        return success(universities);
    }

    /**
     * 新增大学信息
     */
    @ApiOperation("新增大学信息")
    @PreAuthorize("@ss.hasPermi('system:university:add')")
    @Log(title = "大学信息", businessType = BusinessType.INSERT)
    @PostMapping("/add")
    public AjaxResult add(@RequestBody SysUniversityVo sysUniversity)
    {
        return toAjax(sysUniversityService.insertSysUniversity(sysUniversity));
    }

    /**
     * 修改大学信息
     */
    @ApiOperation("修改大学信息")
    @PreAuthorize("@ss.hasPermi('system:university:edit')")
    @Log(title = "大学信息", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody SysUniversity sysUniversity)
    {
        return toAjax(sysUniversityService.updateSysUniversity(sysUniversity));
    }

    /**
     * 删除大学信息
     */
    @ApiOperation("删除大学信息")
    @PreAuthorize("@ss.hasPermi('system:university:remove')")
    @Log(title = "大学信息", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(sysUniversityService.deleteSysUniversityByIds(ids));
    }

    /**
     * 实现批量上传
     */
    //@Test
    @Transactional(rollbackFor = Exception.class)
    @PreAuthorize("@ss.hasPermi('system:university:add')")
    @ApiOperation("实现批量上传")
    @Log(title = "实现批量上传", businessType = BusinessType.UPDATE)
    @PostMapping("/excelUpload")
    public AjaxResult excelUpload(@RequestParam("file") MultipartFile file) throws Exception {
        /* 实现将Excel数据批量存入数据库 */
        /*================================================================================================*/
        ExcelUtil<SysUniversity> util = new ExcelUtil<SysUniversity>(SysUniversity.class);
        List<SysUniversity> list = util.importEasyExcel(file.getInputStream());

        /*================================================================================================*/
        return toAjax(sysUniversityService.insertSysUniversityBatch(list)); //影响行数大于0会返回成功，否则失败
        //return AjaxResult.success();
    }

    /**
     * 校徽上传（专门用于大学校徽）
     */
    @Transactional(rollbackFor = Exception.class)
    @ApiOperation("校徽上传")
    @PreAuthorize("@ss.hasPermi('system:university:edit')")
    @Log(title = "校徽上传", businessType = BusinessType.UPDATE)
    @PostMapping("/uploadBadge")
    public AjaxResult uploadBadge(@RequestParam("file") MultipartFile file, @RequestParam Long id) throws Exception
    {
        if (file.isEmpty())
        {
            return error("上传文件不能为空");
        }

        try {

            String path = FileUploadUtils.upload(file);

            logger.info("校徽文件保存成功");

            SysUniversity sysUniversity = sysUniversityService.selectSysUniversityById(id);
            sysUniversity.setLogo(path);
            sysUniversityService.updateSysUniversity(sysUniversity);

            AjaxResult ajax = AjaxResult.success();
            ajax.put("imgUrl", path);
            ajax.put("fileName", file.getOriginalFilename());
            ajax.put("filePath", path); // 保存到数据库的路径
            return ajax;

        } catch (Exception e) {
            logger.error("校徽上传失败", e);
            return error("上传失败: " + e.getMessage());
        }
    }

    /**
     * 更新大学校徽
     */
    @ApiOperation("更新大学校徽")
    @PreAuthorize("@ss.hasPermi('system:university:edit')")
    @Log(title = "更新大学校徽", businessType = BusinessType.UPDATE)
    @PostMapping("/updateBadge/{universityId}")
    public AjaxResult updateUniversityBadge(
            @PathVariable Long universityId,
            @RequestParam("file") MultipartFile file) throws Exception
    {
        if (file.isEmpty()) {
            return error("上传文件不能为空");
        }

        // 获取大学信息
        SysUniversity university = sysUniversityService.selectSysUniversityById(universityId);
        if (university == null) {
            return error("大学信息不存在");
        }

        // 删除旧的校徽文件（如果有）
        if (StringUtils.isNotEmpty(university.getLogo())) {
            deleteBadgeFile(university.getLogo());
        }

        // 上传新校徽
        AjaxResult uploadResult = uploadBadge(file, universityId);
        if (!uploadResult.isSuccess()) {
            return uploadResult;
        }

        // 获取上传的文件路径
        String newBadgePath = (String) uploadResult.get("filePath");

        // 更新数据库中的校徽路径
        university.setLogo(newBadgePath);
        int result = sysUniversityService.updateSysUniversity(university);

        if (result > 0) {
            new Thread(() -> {
                // 发送消息
                SysMessage sysMessage = new SysMessage();
                sysMessage.setTitle(university.getName() + "更新校徽成功");
                sysMessage.setContent(university.getName() + "成功更新了校徽。");
                sysMessage.setImportant("1");
                sysMessage.setHandleStatus("0");
                sysMessage.setFromUser(getUsername());
                sysMessage.setToDept("4");
                sysMessage.setToName("管理员");
                sysMessage.setStatus("0");
                sysMessageService.insertSysMessage(sysMessage);
            }).start();
            return success("校徽更新成功");
        } else {
            // 如果数据库更新失败，删除刚上传的文件
            deleteBadgeFile(newBadgePath);
            return error("校徽更新失败");
        }
    }

    private boolean deleteBadgeFile(String badgePath) {
        if (StringUtils.isEmpty(badgePath)) {
            return false;
        }
        return FileUtils.deleteFile(badgePath);
    }

    /**
     * 删除大学校徽
     */
    @ApiOperation("删除大学校徽")
    @PreAuthorize("@ss.hasPermi('system:university:edit')")
    @Log(title = "删除大学校徽", businessType = BusinessType.DELETE)
    @DeleteMapping("/deleteBadge/{universityId}")
    public AjaxResult deleteUniversityBadge(@PathVariable Long universityId)
    {
        try {
            SysUniversity university = sysUniversityService.selectSysUniversityById(universityId);
            if (university == null) {
                return error("大学信息不存在");
            }

            if (StringUtils.isEmpty(university.getLogo())) {
                return error("该大学没有校徽文件");
            }

            // 删除物理文件
            boolean fileDeleted = deleteBadgeFile(university.getLogo());

            // 更新数据库，清空校徽路径
            university.setLogo("");
            int result = sysUniversityService.updateSysUniversity(university);

            if (result > 0) {
                String message = fileDeleted ? "校徽删除成功" : "校徽路径已清除，但文件删除失败";
                return success(message);
            } else {
                return error("校徽删除失败");
            }

        } catch (Exception e) {
            logger.error("删除校徽失败", e);
            return error("删除校徽失败: " + e.getMessage());
        }
    }

    /**
     * 查询院校底下的所有直播间
     */
    @ApiOperation("查询院校底下的所有直播间")
    @PreAuthorize("@ss.hasPermi('system:university:query')")
    @GetMapping("/liveRooms/{universityId}")
    public TableDataInfo getLiveRoomsByUniversityId(@PathVariable("universityId") Long universityId)
    {
        startPage();
        LiveRoom liveRoom = new LiveRoom();
        liveRoom.setUniversityId(universityId);
        List<LiveRoom> list = liveRoomService.selectLiveRoomList(liveRoom);
        return getDataTable(list);
    }

    /**
     * 大学报名中学宣讲会（包含直播信息和多个负责老师）
     */
    @ApiOperation("大学报名中学宣讲会")
//    @PreAuthorize("@ss.hasPermi('system:university:edit')")
    @Log(title = "大学报名中学宣讲会", businessType = BusinessType.INSERT)
    @PostMapping("/signUp")
    @Transactional(rollbackFor = Exception.class)
    public AjaxResult signUpLecture(@RequestBody LectureSignUpVo signUpVo) {
        Long universityId = signUpVo.getUniversityId();
        Long lectureId = signUpVo.getLectureId();

        // 获取大学信息
        SysUniversity university = sysUniversityService.selectSysUniversityById(universityId);
        if (university == null) {
            return error("大学信息不存在");
        }

        // 获取宣讲会信息
        SysMidshcoolLecture lecture = sysMidshcoolLectureService.selectSysMidshcoolLectureById(lectureId);
        if (lecture == null) {
            return error("宣讲会信息不存在");
        }

        // 通过宣讲会的schoolName查询中学ID
        SysMiddleSchool middleSchool = sysMiddleSchoolMapper.selectSysMiddleSchoolByName(lecture.getSchoolName());
        if (middleSchool == null) {
            return error("未找到对应的中学信息：" + lecture.getSchoolName());
        }

        // 验证时间段是否在宣讲会时间范围内
        if (signUpVo.getStartTime() == null || signUpVo.getEndTime() == null) {
            return error("直播开始时间和结束时间不能为空");
        }
        if (signUpVo.getStartTime().before(lecture.getStartTime()) || signUpVo.getEndTime().after(lecture.getEndTime())) {
            return error("直播时间段必须在宣讲会时间范围内（" + lecture.getStartTime() + " 至 " + lecture.getEndTime() + "）");
        }
        if (signUpVo.getStartTime().after(signUpVo.getEndTime())) {
            return error("直播开始时间不能晚于结束时间");
        }

        // 检查该时间段是否与该大学的其他报名时间冲突
        SysLectureLives queryLive = new SysLectureLives();
        queryLive.setMiddleSchoolId(middleSchool.getId().longValue());
        queryLive.setUniversityId(universityId);
        List<SysLectureLives> existingLives = sysLectureLivesService.selectSysLectureLivesList(queryLive);
        if (existingLives != null && !existingLives.isEmpty()) {
            // 检查时间冲突
            for (SysLectureLives existingLive : existingLives) {
                // 新时间段的开始时间在已有时间段内，或结束时间在已有时间段内，或完全包含已有时间段
                if ((signUpVo.getStartTime().before(existingLive.getEndTime()) && signUpVo.getEndTime().after(existingLive.getStartTime()))) {
                    return error("该时间段与已报名的时间段冲突（" + existingLive.getStartTime() + " 至 " + existingLive.getEndTime() + "）");
                }
            }
        }

        // 验证老师信息列表
        List<LectureSignUpVo.TeacherInfo> teachers = signUpVo.getTeachers();
        if (teachers == null || teachers.isEmpty()) {
            return error("至少需要指定一位负责老师");
        }

        // ========== 创建直播记录 ==========
        SysLectureLives live = new SysLectureLives();
        live.setMiddleSchoolId(middleSchool.getId().longValue()); // 从中学表获取中学ID
        live.setUniversityId(universityId);
        live.setUniversityName(university.getName());
        live.setLiveTitle(signUpVo.getLiveTitle());
        live.setLiveTopic(signUpVo.getLiveTopic());
        live.setLecturer(signUpVo.getLecturer());
        live.setLiveTime(signUpVo.getLiveTime());
        live.setLiveUrl(signUpVo.getLiveUrl());
        live.setMaxViewers(signUpVo.getMaxViewers());
        live.setDescription(signUpVo.getDescription());
        live.setStartTime(signUpVo.getStartTime());
        live.setEndTime(signUpVo.getEndTime());
        live.setStatus("未开始"); // 初始状态
        live.setViewerCount(0L);
        live.setLineLength(0L);
        sysLectureLivesService.insertSysLectureLives(live);

        // ========== 处理多个负责老师信息 ==========
        for (LectureSignUpVo.TeacherInfo teacherInfo : teachers) {
            Long finalTeacherId = teacherInfo.getTeacherId();
            
            // 如果传入了teacherId，检查老师是否存在
            if (finalTeacherId != null) {
                SysUniversityTeacher existingTeacher = sysUniversityTeacherService.selectSysUniversityTeacherByTeacherId(finalTeacherId);
                if (existingTeacher == null) {
                    throw new RuntimeException("指定的老师不存在：teacherId=" + finalTeacherId);
                }
            } else {
                // 没有传入teacherId，创建新老师
                if (StringUtils.isEmpty(teacherInfo.getTeacherName()) || StringUtils.isEmpty(teacherInfo.getTeacherPosition())) {
                    return error("新建老师时，老师名称和职位为必填项");
                }
                
                SysUniversityTeacher newTeacher = new SysUniversityTeacher();
                newTeacher.setUniversityId(universityId);
                newTeacher.setCollegeId(teacherInfo.getCollegeId());
                newTeacher.setTeacherName(teacherInfo.getTeacherName());
                newTeacher.setTeacherPosition(teacherInfo.getTeacherPosition());
                newTeacher.setTeacherField(teacherInfo.getTeacherField());
                newTeacher.setStatus("在线"); // 默认状态
                sysUniversityTeacherService.insertSysUniversityTeacher(newTeacher);
                finalTeacherId = newTeacher.getTeacherId();
            }

            // ========== 建立直播和老师的关联 ==========
            SysLiveTeacher liveTeacher = new SysLiveTeacher();
            liveTeacher.setLiveId(live.getId());
            liveTeacher.setTeacherId(finalTeacherId);
            sysLiveTeacherMapper.insertSysLiveTeacher(liveTeacher);
        }

        // 在主线程获取当前登录用户信息和单位名称
        LoginUser loginUser = getLoginUser();
        String currentUsername = loginUser.getUsername();
        String fromDeptName = getDeptNameByUserType(loginUser.getUser());

        // 异步发送报名消息给中学
        new Thread(() -> {
            SysMessage sysMessage = new SysMessage();
            sysMessage.setTitle(university.getName() + "报名参加宣讲会");
            sysMessage.setContent(university.getName() + "申请报名参加【" + lecture.getLectureTheme() + "】宣讲会，时间段：" + signUpVo.getStartTime() + " 至 " + signUpVo.getEndTime() + "，请及时处理。");
            sysMessage.setType("大学报名中学宣讲会"); // 报名类型
            sysMessage.setImportant("1");
            sysMessage.setHandleStatus("0");
            sysMessage.setFromUser(fromDeptName);
            sysMessage.setToDept("2"); // 发送给中学
            sysMessage.setToName(lecture.getSchoolName());
            sysMessage.setLectureId(lectureId);
            sysMessage.setStartTime(signUpVo.getStartTime());
            sysMessage.setEndTime(signUpVo.getEndTime());
            sysMessage.setStatus("0");
            sysMessageService.insertSysMessage(sysMessage);
        }).start();

        return success("报名申请已提交，直播和" + teachers.size() + "位负责老师信息已创建");
    }

    /**
     * 根据用户类型获取一级部门名称
     * 
     * @param user 用户信息
     * @return 部门名称
     */
    private String getDeptNameByUserType(SysUser user)
    {
        if (user == null || user.getDeptId() == null)
        {
            return "";
        }
        
        String userType = user.getUserType();
        Long deptId = user.getDeptId();
        
        if ("0".equals(userType))
        {
            // 高校用户
            SysUniversity university = sysUniversityMapper.selectSysUniversityById(deptId);
            return university != null ? university.getName() : "";
        }
        else if ("1".equals(userType))
        {
            // 学院用户
            SysCollege college = sysCollegeMapper.selectSysCollegeByCollegeId(deptId);
            return college != null ? college.getCollegeName() : "";
        }
        else if ("2".equals(userType))
        {
            // 中学用户
            SysMiddleSchool middleSchool = sysMiddleSchoolMapper.selectSysMiddleSchoolById(deptId);
            return middleSchool != null ? middleSchool.getName() : "";
        }
        
        return "";
    }
}
