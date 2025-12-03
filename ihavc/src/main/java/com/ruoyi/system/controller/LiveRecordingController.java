//package com.ruoyi.system.controller;
//
//import java.util.List;
//import javax.servlet.http.HttpServletResponse;
//
//import io.swagger.annotations.Api;
//import io.swagger.annotations.ApiOperation;
//import org.springframework.security.access.prepost.PreAuthorize;
//import org.springframework.beans.factory.annotation.Autowired;
//import org.springframework.web.bind.annotation.GetMapping;
//import org.springframework.web.bind.annotation.PostMapping;
//import org.springframework.web.bind.annotation.PutMapping;
//import org.springframework.web.bind.annotation.DeleteMapping;
//import org.springframework.web.bind.annotation.PathVariable;
//import org.springframework.web.bind.annotation.RequestBody;
//import org.springframework.web.bind.annotation.RequestMapping;
//import org.springframework.web.bind.annotation.RestController;
//import com.ruoyi.common.annotation.Log;
//import com.ruoyi.common.core.controller.BaseController;
//import com.ruoyi.common.core.domain.AjaxResult;
//import com.ruoyi.common.enums.BusinessType;
//import com.ruoyi.system.domain.LiveRecording;
//import com.ruoyi.system.service.ILiveRecordingService;
//import com.ruoyi.common.utils.poi.ExcelUtil;
//import com.ruoyi.common.core.page.TableDataInfo;
//
///**
// * 直播回放Controller
// *
// * @author ruoyi
// * @date 2025-11-28
// */
//@Api(tags = "直播回放管理")
//@RestController
//@RequestMapping("/system/recording")
//public class LiveRecordingController extends BaseController
//{
//    @Autowired
//    private ILiveRecordingService liveRecordingService;
//
//    /**
//     * 查询直播回放列表
//     */
//    @ApiOperation("查询直播回放列表")
//    @PreAuthorize("@ss.hasPermi('system:recording:list')")
//    @GetMapping("/list")
//    public TableDataInfo list(LiveRecording liveRecording)
//    {
//        startPage();
//        List<LiveRecording> list = liveRecordingService.selectLiveRecordingList(liveRecording);
//        return getDataTable(list);
//    }
//
//    /**
//     * 导出直播回放列表
//     */
//    @ApiOperation("导出直播回放列表")
//    @PreAuthorize("@ss.hasPermi('system:recording:export')")
//    @Log(title = "直播回放", businessType = BusinessType.EXPORT)
//    @PostMapping("/export")
//    public void export(HttpServletResponse response, LiveRecording liveRecording)
//    {
//        List<LiveRecording> list = liveRecordingService.selectLiveRecordingList(liveRecording);
//        ExcelUtil<LiveRecording> util = new ExcelUtil<LiveRecording>(LiveRecording.class);
//        util.exportExcel(response, list, "直播回放数据");
//    }
//
//    /**
//     * 获取直播回放详细信息
//     */
//    @ApiOperation("获取直播回放详细信息")
//    @PreAuthorize("@ss.hasPermi('system:recording:query')")
//    @GetMapping(value = "/{id}")
//    public AjaxResult getInfo(@PathVariable("id") Long id)
//    {
//        return success(liveRecordingService.selectLiveRecordingById(id));
//    }
//
//    /**
//     * 新增直播回放
//     */
//    @ApiOperation("新增直播回放")
//    @PreAuthorize("@ss.hasPermi('system:recording:add')")
//    @Log(title = "直播回放", businessType = BusinessType.INSERT)
//    @PostMapping
//    public AjaxResult add(@RequestBody LiveRecording liveRecording)
//    {
//        return toAjax(liveRecordingService.insertLiveRecording(liveRecording));
//    }
//
//    /**
//     * 修改直播回放
//     */
//    @ApiOperation("修改直播回放")
//    @PreAuthorize("@ss.hasPermi('system:recording:edit')")
//    @Log(title = "直播回放", businessType = BusinessType.UPDATE)
//    @PutMapping
//    public AjaxResult edit(@RequestBody LiveRecording liveRecording)
//    {
//        return toAjax(liveRecordingService.updateLiveRecording(liveRecording));
//    }
//
//    /**
//     * 删除直播回放
//     */
//    @ApiOperation("删除直播回放")
//    @PreAuthorize("@ss.hasPermi('system:recording:remove')")
//    @Log(title = "直播回放", businessType = BusinessType.DELETE)
//	@DeleteMapping("/{ids}")
//    public AjaxResult remove(@PathVariable Long[] ids)
//    {
//        return toAjax(liveRecordingService.deleteLiveRecordingByIds(ids));
//    }
//}
