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
//import com.ruoyi.system.domain.LiveStream;
//import com.ruoyi.system.service.ILiveStreamService;
//import com.ruoyi.common.utils.poi.ExcelUtil;
//import com.ruoyi.common.core.page.TableDataInfo;
//
///**
// * 直播流信息Controller
// *
// * @author ruoyi
// * @date 2025-11-28
// */
//@Api(tags = "直播流信息管理")
//@RestController
//@RequestMapping("/system/stream")
//public class LiveStreamController extends BaseController
//{
//    @Autowired
//    private ILiveStreamService liveStreamService;
//
//    /**
//     * 查询直播流信息列表
//     */
//    @ApiOperation("查询直播流信息列表")
//    @PreAuthorize("@ss.hasPermi('system:stream:list')")
//    @GetMapping("/list")
//    public TableDataInfo list(LiveStream liveStream)
//    {
//        startPage();
//        List<LiveStream> list = liveStreamService.selectLiveStreamList(liveStream);
//        return getDataTable(list);
//    }
//
//    /**
//     * 导出直播流信息列表
//     */
//    @ApiOperation("导出直播流信息列表")
//    @PreAuthorize("@ss.hasPermi('system:stream:export')")
//    @Log(title = "直播流信息", businessType = BusinessType.EXPORT)
//    @PostMapping("/export")
//    public void export(HttpServletResponse response, LiveStream liveStream)
//    {
//        List<LiveStream> list = liveStreamService.selectLiveStreamList(liveStream);
//        ExcelUtil<LiveStream> util = new ExcelUtil<LiveStream>(LiveStream.class);
//        util.exportExcel(response, list, "直播流信息数据");
//    }
//
//    /**
//     * 获取直播流信息详细信息
//     */
//    @ApiOperation("获取直播流信息详细信息")
//    @PreAuthorize("@ss.hasPermi('system:stream:query')")
//    @GetMapping(value = "/{id}")
//    public AjaxResult getInfo(@PathVariable("id") Long id)
//    {
//        return success(liveStreamService.selectLiveStreamById(id));
//    }
//
//    /**
//     * 新增直播流信息
//     */
//    @ApiOperation("新增直播流信息")
//    @PreAuthorize("@ss.hasPermi('system:stream:add')")
//    @Log(title = "直播流信息", businessType = BusinessType.INSERT)
//    @PostMapping
//    public AjaxResult add(@RequestBody LiveStream liveStream)
//    {
//        return toAjax(liveStreamService.insertLiveStream(liveStream));
//    }
//
//    /**
//     * 修改直播流信息
//     */
//    @ApiOperation("修改直播流信息")
//    @PreAuthorize("@ss.hasPermi('system:stream:edit')")
//    @Log(title = "直播流信息", businessType = BusinessType.UPDATE)
//    @PutMapping
//    public AjaxResult edit(@RequestBody LiveStream liveStream)
//    {
//        return toAjax(liveStreamService.updateLiveStream(liveStream));
//    }
//
//    /**
//     * 删除直播流信息
//     */
//    @ApiOperation("删除直播流信息")
//    @PreAuthorize("@ss.hasPermi('system:stream:remove')")
//    @Log(title = "直播流信息", businessType = BusinessType.DELETE)
//	@DeleteMapping("/{ids}")
//    public AjaxResult remove(@PathVariable Long[] ids)
//    {
//        return toAjax(liveStreamService.deleteLiveStreamByIds(ids));
//    }
//}
