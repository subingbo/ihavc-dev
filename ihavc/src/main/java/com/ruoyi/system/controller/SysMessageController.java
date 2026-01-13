package com.ruoyi.system.controller;

import java.util.List;
import javax.servlet.http.HttpServletResponse;

import com.ruoyi.system.domain.dto.SysMessageBatchDto;
import com.ruoyi.system.service.ISysUniversityLectureStatusService;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import com.ruoyi.common.annotation.Log;
import com.ruoyi.common.core.controller.BaseController;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.common.enums.BusinessType;
import com.ruoyi.system.domain.SysMessage;
import com.ruoyi.system.domain.SysUniversityLectureStatus;
import com.ruoyi.system.service.ISysMessageService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * SysMessageController
 * 
 * @author ruoyi
 * @date 2025-12-20
 */
@Api(tags = "消息管理")
@RestController
@RequestMapping("/system/message")
public class SysMessageController extends BaseController
{
    @Autowired
    private ISysMessageService sysMessageService;

    @Autowired
    private ISysUniversityLectureStatusService universityLectureStatusService;

    /**
     * 查询消息列表
     */
    @ApiOperation("查询消息列表")
    @PreAuthorize("@ss.hasPermi('system:message:list')")
    @GetMapping("/list")
    public TableDataInfo list(SysMessage sysMessage)
    {
        startPage();
        List<SysMessage> list = sysMessageService.selectSysMessageList(sysMessage);
        return getDataTable(list);
    }

    /**
     * 导出消息列表
     */
    @ApiOperation("导出消息列表")
    @PreAuthorize("@ss.hasPermi('system:message:export')")
    @Log(title = "消息", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, SysMessage sysMessage)
    {
        List<SysMessage> list = sysMessageService.selectSysMessageList(sysMessage);
        ExcelUtil<SysMessage> util = new ExcelUtil<SysMessage>(SysMessage.class);
        util.exportExcel(response, list, "消息数据");
    }

    /**
     * 获取消息详细信息
     */
    @ApiOperation("获取消息详细信息")
    @PreAuthorize("@ss.hasPermi('system:message:query')")
    @GetMapping(value = "/{messageId}")
    public AjaxResult getInfo(@PathVariable("messageId") Long messageId)
    {
        return success(sysMessageService.selectSysMessageVoByMessageId(messageId));
    }

    /**
     * 新增消息（支持单个或批量）
     */
    @ApiOperation("新增消息")
    @PreAuthorize("@ss.hasPermi('system:message:add')")
    @Log(title = "消息", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody Object messageData)
    {
        // 判断是单个消息还是消息数组
        if (messageData instanceof List)
        {
            List<SysMessage> messageList = (List<SysMessage>) messageData;
            return toAjax(sysMessageService.insertSysMessageBatch(messageList));
        }
        else
        {
            SysMessage sysMessage = (SysMessage) messageData;
            return toAjax(sysMessageService.insertSysMessage(sysMessage));
        }
    }

    /**
     * 批量发送消息（公共字段+接收者列表）
     */
    @ApiOperation("批量发送消息")
    @PreAuthorize("@ss.hasPermi('system:message:add')")
    @Log(title = "消息", businessType = BusinessType.INSERT)
    @PostMapping("/batch")
    public AjaxResult addBatch(@RequestBody SysMessageBatchDto batchDto)
    {
        return toAjax(sysMessageService.insertSysMessageBatchByDto(batchDto));
    }

    /**
     * 修改消息
     */
    @ApiOperation("修改消息")
    @PreAuthorize("@ss.hasPermi('system:message:edit')")
    @Log(title = "消息", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody SysMessage sysMessage)
    {
        return toAjax(sysMessageService.updateSysMessage(sysMessage));
    }

    /**
     * 删除消息
     */
    @ApiOperation("删除消息")
    @PreAuthorize("@ss.hasPermi('system:message:remove')")
    @Log(title = "消息", businessType = BusinessType.DELETE)
	@DeleteMapping("/{messageIds}")
    public AjaxResult remove(@PathVariable Long[] messageIds)
    {
        return toAjax(sysMessageService.deleteSysMessageByMessageIds(messageIds));
    }

    /**
     * 审核大学报名宣讲会申请
     */
    @ApiOperation("审核大学报名宣讲会申请")
    @PreAuthorize("@ss.hasPermi('system:message:edit')")
    @Log(title = "审核报名申请", businessType = BusinessType.UPDATE)
    @PostMapping("/handleLectureApplication")
    public AjaxResult handleLectureApplication(
            @RequestParam Long universityId,
            @RequestParam Long lectureId,
            @RequestParam String approvalStatus,
            @RequestParam(required = false) Long messageId)
    {
        // 验证审核状态参数（2-同意，3-拒绝）
        if (!"2".equals(approvalStatus) && !"3".equals(approvalStatus))
        {
            return error("审核状态参数错误，必须为2（同意）或3（拒绝）");
        }

        // 查询报名状态记录
        SysUniversityLectureStatus lectureStatus = universityLectureStatusService
                .selectByUniversityIdAndLectureId(universityId, lectureId);
        
        if (lectureStatus == null)
        {
            return error("未找到该报名记录");
        }

        // 检查当前状态是否为审核中
        if (!"1".equals(lectureStatus.getStatus()))
        {
            return error("该报名申请当前状态不是审核中，无法处理");
        }

        // 更新报名状态
        lectureStatus.setStatus(approvalStatus);
        int result = universityLectureStatusService.updateSysUniversityLectureStatus(lectureStatus);

        if (result <= 0)
        {
            return error("审核失败");
        }

        // 如果提供了messageId，更新消息的处理状态
        if (messageId != null)
        {
            SysMessage message = sysMessageService.selectSysMessageByMessageId(messageId);
            if (message != null)
            {
                message.setHandleStatus("1"); // 已处理
                sysMessageService.updateSysMessage(message);
            }
        }

        String statusText = "2".equals(approvalStatus) ? "同意" : "拒绝";
        return success("已" + statusText + "该报名申请");
    }
}
