package com.ruoyi.system.controller;

import java.util.List;
import javax.servlet.http.HttpServletResponse;

import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.ruoyi.common.annotation.Log;
import com.ruoyi.common.core.controller.BaseController;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.common.enums.BusinessType;
import com.ruoyi.system.domain.SysTeacherQueue;
import com.ruoyi.system.service.ISysTeacherQueueService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 学生咨询老师排队Controller
 * 
 * @author ruoyi
 * @date 2025-12-22
 */
@Api(tags = "学生咨询老师排队管理")
@RestController
@RequestMapping("/system/queue")
public class SysTeacherQueueController extends BaseController
{
    @Autowired
    private ISysTeacherQueueService sysTeacherQueueService;

    /**
     * 学生加入排队
     */
    @ApiOperation("学生加入排队")
    // @PreAuthorize("@ss.hasPermi('system:queue:join')")  // 暂时注释，用于测试
    @Log(title = "加入排队", businessType = BusinessType.INSERT)
    @PostMapping("/join/{liveId}/{teacherId}")
    public AjaxResult joinQueue(@PathVariable Long liveId, @PathVariable Long teacherId)
    {
        return toAjax(sysTeacherQueueService.joinQueue(liveId, teacherId));
    }

    /**
     * 学生退出排队
     */
    @ApiOperation("学生退出排队")
    // @PreAuthorize("@ss.hasPermi('system:queue:leave')")  // 暂时注释，用于测试
    @Log(title = "退出排队", businessType = BusinessType.UPDATE)
    @PostMapping("/leave/{liveId}/{teacherId}")
    public AjaxResult leaveQueue(@PathVariable Long liveId, @PathVariable Long teacherId)
    {
        return toAjax(sysTeacherQueueService.leaveQueue(liveId, teacherId));
    }

    /**
     * 获取老师的排队列表
     */
    @ApiOperation("获取老师的排队列表")
    // @PreAuthorize("@ss.hasPermi('system:queue:query')")  // 暂时注释，用于测试
    @GetMapping("/teacher/{liveId}/{teacherId}")
    public AjaxResult getTeacherQueue(@PathVariable Long liveId, @PathVariable Long teacherId)
    {
        List<SysTeacherQueue> list = sysTeacherQueueService.getTeacherQueueList(liveId, teacherId);
        return success(list);
    }

    /**
     * 获取老师当前排队人数
     */
    @ApiOperation("获取老师当前排队人数")
    // @PreAuthorize("@ss.hasPermi('system:queue:query')")  // 暂时注释，用于测试
    @GetMapping("/count/{liveId}/{teacherId}")
    public AjaxResult getQueueCount(@PathVariable Long liveId, @PathVariable Long teacherId)
    {
        int count = sysTeacherQueueService.getQueueCount(liveId, teacherId);
        return success(count);
    }

    /**
     * 获取当前用户在指定直播间的排队列表
     */
    @ApiOperation("获取当前用户的排队列表")
    // @PreAuthorize("@ss.hasPermi('system:queue:query')")  // 暂时注释，用于测试
    @GetMapping("/user/{liveId}")
    public AjaxResult getCurrentUserQueueList(@PathVariable Long liveId)
    {
        SysTeacherQueue query = new SysTeacherQueue();
        query.setLiveId(liveId);
        query.setStudentUserId(getUserId()); // 获取当前登录用户ID
        List<SysTeacherQueue> list = sysTeacherQueueService.selectSysTeacherQueueList(query);
        return success(list);
    }

    /**
     * 老师开始咨询
     */
    @ApiOperation("老师开始咨询")
    // @PreAuthorize("@ss.hasPermi('system:queue:start')")  // 暂时注释，用于测试
    @Log(title = "开始咨询", businessType = BusinessType.UPDATE)
    @PostMapping("/start/{queueId}")
    public AjaxResult startConsulting(@PathVariable Long queueId)
    {
        SysTeacherQueue queue = sysTeacherQueueService.startConsulting(queueId);
        if (queue == null)
        {
            return error("开始咨询失败，请检查排队状态");
        }
        return success(queue);
    }

    /**
     * 结束咨询
     */
    @ApiOperation("结束咨询")
    // @PreAuthorize("@ss.hasPermi('system:queue:end')")  // 暂时注释，用于测试
    @Log(title = "结束咨询", businessType = BusinessType.UPDATE)
    @PostMapping("/end/{queueId}")
    public AjaxResult endConsulting(@PathVariable Long queueId)
    {
        return toAjax(sysTeacherQueueService.endConsulting(queueId));
    }

    /**
     * 查询学生咨询老师排队列表
     */
    @ApiOperation("查询学生咨询老师排队列表")
    @PreAuthorize("@ss.hasPermi('system:queue:list')")
    @GetMapping("/list")
    public TableDataInfo list(SysTeacherQueue sysTeacherQueue)
    {
        startPage();
        List<SysTeacherQueue> list = sysTeacherQueueService.selectSysTeacherQueueList(sysTeacherQueue);
        return getDataTable(list);
    }

    /**
     * 导出学生咨询老师排队列表
     */
    @ApiOperation("导出学生咨询老师排队列表")
    @PreAuthorize("@ss.hasPermi('system:queue:export')")
    @Log(title = "学生咨询老师排队", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, SysTeacherQueue sysTeacherQueue)
    {
        List<SysTeacherQueue> list = sysTeacherQueueService.selectSysTeacherQueueList(sysTeacherQueue);
        ExcelUtil<SysTeacherQueue> util = new ExcelUtil<SysTeacherQueue>(SysTeacherQueue.class);
        util.exportExcel(response, list, "学生咨询老师排队数据");
    }

    /**
     * 获取学生咨询老师排队详细信息
     */
    @ApiOperation("获取学生咨询老师排队详细信息")
    @PreAuthorize("@ss.hasPermi('system:queue:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(sysTeacherQueueService.selectSysTeacherQueueById(id));
    }

    /**
     * 新增学生咨询老师排队
     */
    @ApiOperation("新增学生咨询老师排队")
    @PreAuthorize("@ss.hasPermi('system:queue:add')")
    @Log(title = "学生咨询老师排队", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody SysTeacherQueue sysTeacherQueue)
    {
        return toAjax(sysTeacherQueueService.insertSysTeacherQueue(sysTeacherQueue));
    }

    /**
     * 修改学生咨询老师排队
     */
    @ApiOperation("修改学生咨询老师排队")
    @PreAuthorize("@ss.hasPermi('system:queue:edit')")
    @Log(title = "学生咨询老师排队", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody SysTeacherQueue sysTeacherQueue)
    {
        return toAjax(sysTeacherQueueService.updateSysTeacherQueue(sysTeacherQueue));
    }

    /**
     * 删除学生咨询老师排队
     */
    @ApiOperation("删除学生咨询老师排队")
    @PreAuthorize("@ss.hasPermi('system:queue:remove')")
    @Log(title = "学生咨询老师排队", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(sysTeacherQueueService.deleteSysTeacherQueueByIds(ids));
    }
}
