package com.ruoyi.system.controller;

import java.util.List;
import javax.servlet.http.HttpServletResponse;

import com.ruoyi.system.domain.SysLectureLives;
import com.ruoyi.system.domain.SysMessage;
import com.ruoyi.system.domain.SysUniversity;
import com.ruoyi.system.domain.vo.UniversitySimpleVo;
import com.ruoyi.system.domain.vo.ReviewSignUpVo;
import com.ruoyi.system.domain.vo.LiveReviewVo;
import com.ruoyi.system.service.ISysLectureLivesService;
import com.ruoyi.system.service.ISysMessageService;
import com.ruoyi.system.service.ISysUniversityService;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import com.ruoyi.common.annotation.Log;
import com.ruoyi.common.core.controller.BaseController;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.common.enums.BusinessType;
import com.ruoyi.system.domain.SysMidshcoolLecture;
import com.ruoyi.system.service.ISysMidshcoolLectureService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 中学在线咨询会信息Controller
 * 
 * @author ruoyi
 * @date 2025-11-18
 */
@Api(tags = "中学在线咨询会信息管理")
@RestController
@RequestMapping("/system/lecture")
public class SysMidshcoolLectureController extends BaseController
{
    @Autowired
    private ISysMidshcoolLectureService sysMidshcoolLectureService;

    @Autowired
    private ISysLectureLivesService sysLectureLivesService;

    @Autowired
    private ISysMessageService sysMessageService;

    @Autowired
    private ISysUniversityService sysUniversityService;

    /**
     * 查询中学在线咨询会信息列表
     */
    @ApiOperation("查询中学在线咨询会信息列表")
//    @PreAuthorize("@ss.hasPermi('system:lecture:list')")
    @GetMapping("/list")
    public TableDataInfo list(SysMidshcoolLecture sysMidshcoolLecture)
    {
        startPage();
        List<SysMidshcoolLecture> list = sysMidshcoolLectureService.selectSysMidshcoolLectureList(sysMidshcoolLecture);
        return getDataTable(list);
    }

    /**
     * 导出中学在线咨询会信息列表
     */
    @ApiOperation("导出中学在线咨询会信息列表")
    @PreAuthorize("@ss.hasPermi('system:lecture:export')")
    @Log(title = "中学在线咨询会信息", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, SysMidshcoolLecture sysMidshcoolLecture)
    {
        List<SysMidshcoolLecture> list = sysMidshcoolLectureService.selectSysMidshcoolLectureList(sysMidshcoolLecture);
        ExcelUtil<SysMidshcoolLecture> util = new ExcelUtil<SysMidshcoolLecture>(SysMidshcoolLecture.class);
        util.exportExcel(response, list, "中学在线咨询会信息数据");
    }

    /**
     * 获取中学在线咨询会信息详细信息
     */
    @ApiOperation("获取中学在线咨询会信息详细信息")
//    @PreAuthorize("@ss.hasPermi('system:lecture:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(sysMidshcoolLectureService.selectSysMidshcoolLectureById(id));
    }

    /**
     * 新增中学在线咨询会信息
     */
    @ApiOperation("新增中学在线咨询会信息")
    @PreAuthorize("@ss.hasPermi('system:lecture:add')")
    @Log(title = "中学在线咨询会信息", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody SysMidshcoolLecture sysMidshcoolLecture)
    {
        return toAjax(sysMidshcoolLectureService.insertSysMidshcoolLecture(sysMidshcoolLecture));
    }

    /**
     * 修改中学在线咨询会信息
     */
    @ApiOperation("修改中学在线咨询会信息")
    @PreAuthorize("@ss.hasPermi('system:lecture:edit')")
    @Log(title = "中学在线咨询会信息", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody SysMidshcoolLecture sysMidshcoolLecture)
    {
        return toAjax(sysMidshcoolLectureService.updateSysMidshcoolLecture(sysMidshcoolLecture));
    }

    /**
     * 删除中学在线咨询会信息
     */
    @ApiOperation("删除中学在线咨询会信息")
    @PreAuthorize("@ss.hasPermi('system:lecture:remove')")
    @Log(title = "中学在线咨询会信息", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(sysMidshcoolLectureService.deleteSysMidshcoolLectureByIds(ids));
    }

    /**
     * 按分钟时间查询中学在线咨询会信息
     */
    @ApiOperation("按分钟时间查询中学在线咨询会信息")
    @PreAuthorize("@ss.hasPermi('system:lecture:list')")
    @GetMapping("/minute/{minuteTime}")
    public TableDataInfo listByMinuteTime(@PathVariable String minuteTime)
    {
        startPage();
        List<SysMidshcoolLecture> list = sysMidshcoolLectureService.selectSysMidshcoolLectureByMinuteTime(minuteTime);
        return getDataTable(list);
    }

    /**
     * 按时间范围查询中学在线咨询会信息
     */
    @ApiOperation("按时间范围查询中学在线咨询会信息")
    @PreAuthorize("@ss.hasPermi('system:lecture:list')")
    @GetMapping("/timerange")
    public TableDataInfo listByTimeRange(SysMidshcoolLecture sysMidshcoolLecture)
    {
        startPage();
        List<SysMidshcoolLecture> list = sysMidshcoolLectureService.selectSysMidshcoolLectureByTimeRange(sysMidshcoolLecture);
        return getDataTable(list);
    }

    /**
     * 查询当前分钟的中学在线咨询会信息
     */
    @ApiOperation("查询当前分钟的中学在线咨询会信息")
    @PreAuthorize("@ss.hasPermi('system:lecture:list')")
    @GetMapping("/current")
    public TableDataInfo listCurrentMinute()
    {
        startPage();
        List<SysMidshcoolLecture> list = sysMidshcoolLectureService.selectSysMidshcoolLectureByCurrentMinute();
        return getDataTable(list);
    }

    /**
     * 按开始时间查询中学在线咨询会信息
     */
    @ApiOperation("按开始时间查询中学在线咨询会信息")
    @PreAuthorize("@ss.hasPermi('system:lecture:list')")
    @GetMapping("/start/{startTime}")
    public TableDataInfo listByStartTime(@PathVariable String startTime)
    {
        startPage();
        List<SysMidshcoolLecture> list = sysMidshcoolLectureService.selectSysMidshcoolLectureByStartTime(startTime);
        return getDataTable(list);
    }

    /**
     * 按结束时间查询中学在线咨询会信息
     */
    @ApiOperation("按结束时间查询中学在线咨询会信息")
    @PreAuthorize("@ss.hasPermi('system:lecture:list')")
    @GetMapping("/end/{endTime}")
    public TableDataInfo listByEndTime(@PathVariable String endTime)
    {
        startPage();
        List<SysMidshcoolLecture> list = sysMidshcoolLectureService.selectSysMidshcoolLectureByEndTime(endTime);
        return getDataTable(list);
    }

    /**
     * 查询中学宣讲会下的所有院校直播间
     */
    @ApiOperation("查询中学宣讲会下的所有院校直播间")
    @GetMapping("/school/{id}")
    public TableDataInfo listSchool(@PathVariable Long id){
        startPage();
        List<SysLectureLives> sysLectureLives = sysLectureLivesService.selectSysLectureLivesByMidshcoolId(id);
        return getDataTable((List<SysLectureLives>) sysLectureLives);
    }

    /**
     * 向院校发出邀请，邀请院校来参加中学宣讲会
     */
    @ApiOperation("向院校发出邀请参加中学宣讲会")
//    @PreAuthorize("@ss.hasPermi('system:lecture:edit')")
    @Log(title = "向院校发出邀请", businessType = BusinessType.INSERT)
    @PostMapping("/invite")
    public AjaxResult inviteUniversity(@RequestParam Long lectureId, @RequestParam Long[] universityIds)
    {
        // 获取宣讲会信息
        SysMidshcoolLecture lecture = sysMidshcoolLectureService.selectSysMidshcoolLectureById(lectureId);
        if (lecture == null) {
            return error("宣讲会信息不存在");
        }

        // 校验院校ID数组
        if (universityIds == null || universityIds.length == 0) {
            return error("请至少选择一所院校");
        }

        // 在主线程获取用户名
        String currentUsername = getUsername();

        // 循环处理每个院校
        int successCount = 0;
        for (Long universityId : universityIds) {
            // 获取院校信息
            SysUniversity university = sysUniversityService.selectSysUniversityById(universityId);
            if (university == null) {
                continue; // 跳过不存在的院校
            }

            // 异步发送邀请消息给院校
            new Thread(() -> {
                SysMessage sysMessage = new SysMessage();
                sysMessage.setTitle(lecture.getSchoolName() + "邀请您参加宣讲会");
                sysMessage.setContent(lecture.getSchoolName() + "邀请您参加【" + lecture.getLectureTheme() + "】宣讲会,请及时处理。");
                sysMessage.setType("邀请"); // 邀请类型
                sysMessage.setImportant("1");
                sysMessage.setHandleStatus("0");
                sysMessage.setFromUser(currentUsername);
                sysMessage.setToDept("0"); // 发送给高校
                sysMessage.setToName(university.getName());
                sysMessage.setToId(university.getId());
                sysMessage.setLectureId(lectureId);
                sysMessage.setStartTime(lecture.getStartTime());
                sysMessage.setEndTime(lecture.getEndTime());
                sysMessage.setStatus("0");
                sysMessageService.insertSysMessage(sysMessage);
            }).start();
            
            successCount++;
        }

        if (successCount == 0) {
            return error("所有院校信息均不存在");
        }

        return success("已向" + successCount + "所院校发送邀请");
    }

    /**
     * 中学审核高校报名
     */
    @ApiOperation("中学审核高校报名")
//    @PreAuthorize("@ss.hasPermi('system:lecture:edit')")
    @Log(title = "中学审核高校报名", businessType = BusinessType.UPDATE)
    @PostMapping("/reviewSignUp")
    public AjaxResult reviewSignUp(@RequestBody ReviewSignUpVo reviewVo)
    {
        // 验证参数
        if (reviewVo.getMessageId() == null) {
            return error("消息ID不能为空");
        }
        if (reviewVo.getApproved() == null) {
            return error("请选择同意或拒绝");
        }
        if (!reviewVo.getApproved() && (reviewVo.getReason() == null || reviewVo.getReason().trim().isEmpty())) {
            return error("拒绝时必须填写拒绝原因");
        }

        // 获取消息信息
        SysMessage message = sysMessageService.selectSysMessageByMessageId(reviewVo.getMessageId());
        if (message == null) {
            return error("消息不存在");
        }

        // 检查是否已经处理
        if ("1".equals(message.getHandleStatus())) {
            return error("该消息已经处理过了");
        }

        // 检查消息类型
        if (!"大学报名中学宣讲会".equals(message.getType())) {
            return error("该消息不是报名类型消息");
        }

        // 获取直播间ID、高校ID和宣讲会ID
        Long liveId = message.getLiveId();
        Long universityId = message.getFromDeptId();
        Long lectureId = message.getLectureId();

        if (liveId == null) {
            return error("消息中未包含直播间信息");
        }
        if (universityId == null) {
            return error("消息中未包含高校信息");
        }
        if (lectureId == null) {
            return error("消息中未包含宣讲会信息");
        }

        // 查询直播间信息
        SysLectureLives live = new SysLectureLives();
        live.setId(liveId);
        List<SysLectureLives> liveList = sysLectureLivesService.selectSysLectureLivesList(live);
        if (liveList == null || liveList.isEmpty()) {
            return error("直播间信息不存在");
        }
        SysLectureLives targetLive = liveList.get(0);

        // 检查直播间审核状态
        if (!"1".equals(targetLive.getAuditStatus())) {
            return error("该直播间不是审核中状态，无法审核");
        }

        // 获取高校信息
        SysUniversity university = sysUniversityService.selectSysUniversityById(universityId);
        if (university == null) {
            return error("高校信息不存在");
        }

        // 获取宣讲会信息
        SysMidshcoolLecture lecture = sysMidshcoolLectureService.selectSysMidshcoolLectureById(lectureId);
        if (lecture == null) {
            return error("宣讲会信息不存在");
        }

        // 在主线程获取当前用户信息
        String currentUsername = getUsername();

        // 根据审核结果更新直播间状态
        SysLectureLives updateLive = new SysLectureLives();
        updateLive.setId(liveId);
        String resultMessage;
        String notifyContent;

        if (reviewVo.getApproved()) {
            // 同意
            updateLive.setAuditStatus("2"); // 已同意
            sysLectureLivesService.updateSysLectureLives(updateLive);
            resultMessage = "已同意" + university.getName() + "的报名申请";
            notifyContent = "您的报名申请已通过审核，请及时准备直播内容。";
        } else {
            // 拒绝
            updateLive.setAuditStatus("3"); // 已拒绝
            sysLectureLivesService.updateSysLectureLives(updateLive);
            resultMessage = "已拒绝" + university.getName() + "的报名申请";
            notifyContent = "您的报名申请被拒绝，拒绝原因：" + reviewVo.getReason();
        }

        // 更新消息状态
        message.setHandleStatus("1"); // 已处理
        message.setStatus("1"); // 已读
        sysMessageService.updateSysMessage(message);

        // 异步发送通知消息给高校
        new Thread(() -> {
            SysMessage notifyMessage = new SysMessage();
            notifyMessage.setTitle("报名审核结果通知");
            notifyMessage.setContent(lecture.getSchoolName() + "对您报名【" + lecture.getLectureTheme() + "】宣讲会的审核结果：" + notifyContent);
            notifyMessage.setType("报名审核通知");
            notifyMessage.setImportant("1");
            notifyMessage.setHandleStatus("1"); // 通知类消息默认已处理
            notifyMessage.setFromUser(currentUsername);
            notifyMessage.setToDept("0"); // 发送给高校
            notifyMessage.setToName(university.getName());
            notifyMessage.setToId(universityId);
            notifyMessage.setLectureId(lectureId);
            notifyMessage.setLiveId(liveId);
            notifyMessage.setStartTime(message.getStartTime());
            notifyMessage.setEndTime(message.getEndTime());
            notifyMessage.setStatus("0"); // 未读
            sysMessageService.insertSysMessage(notifyMessage);
        }).start();

        return success(resultMessage);
    }

    /**
     * 查询直播间审核详情
     * 用于中学审核时查看高校直播间详细内容（包括 live_title 和 description）
     */
    @ApiOperation("查询直播间审核详情")
//    @PreAuthorize("@ss.hasPermi('system:lecture:query')")
    @GetMapping("/liveReview/{liveId}")
    public AjaxResult getLiveReviewDetail(@PathVariable("liveId") Long liveId)
    {
        if (liveId == null) {
            return error("直播间ID不能为空");
        }

        LiveReviewVo liveReview = sysLectureLivesService.selectLiveReviewDetailById(liveId);
        if (liveReview == null) {
            return error("直播间信息不存在");
        }

        return success(liveReview);
    }

    /**
     * 查询咨询会信息及参加的所有高校
     */
    @ApiOperation("查询咨询会信息及参加的所有高校")
    @GetMapping("/universities")
    public AjaxResult getUniversitiesByLectureId(@RequestParam Long lectureId)
    {
        return success(sysMidshcoolLectureService.selectLectureWithUniversitiesByLectureId(lectureId));
    }

    /**
     * 根据中学名查询所有宣讲会信息及参加的所有高校
     */
    @ApiOperation("根据中学名查询所有宣讲会信息及参加的所有高校")
    @GetMapping("/universities/bySchool")
    public AjaxResult getLecturesWithUniversitiesBySchoolName(@RequestParam String schoolName)
    {
        return success(sysMidshcoolLectureService.selectLecturesWithUniversitiesBySchoolName(schoolName));
    }

}
