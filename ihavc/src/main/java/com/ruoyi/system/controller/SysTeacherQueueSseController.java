package com.ruoyi.system.controller;

import com.ruoyi.framework.sse.QueueCountSseEmitterService;
import com.ruoyi.system.service.ISysTeacherQueueService;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.servlet.mvc.method.annotation.SseEmitter;

/**
 * 老师咨询排队SSE控制器 - 用于实时推送排队人数
 * 
 * @author ruoyi
 * @date 2026-02-02
 */
@Api(tags = "老师咨询排队SSE管理")
@RestController
@RequestMapping("/system/queue/sse")
public class SysTeacherQueueSseController {

    @Autowired
    private QueueCountSseEmitterService queueCountSseEmitterService;
    
    @Autowired
    private ISysTeacherQueueService sysTeacherQueueService;

    /**
     * 订阅指定直播间和老师的排队人数更新
     * 
     * @param liveId 直播间ID
     * @param teacherId 老师ID
     * @return SseEmitter SSE发射器
     */
    @ApiOperation("订阅排队人数更新")
    @GetMapping("/subscribe/{liveId}/{teacherId}")
    public SseEmitter subscribeQueueCount(@PathVariable Long liveId, @PathVariable Long teacherId) {
        // 创建SSE连接
        SseEmitter emitter = queueCountSseEmitterService.createSseEmitter(liveId, teacherId);
        
        // 立即发送当前排队人数
        int currentCount = sysTeacherQueueService.getQueueCount(liveId, teacherId);
        queueCountSseEmitterService.sendQueueCount(liveId, teacherId, currentCount);
        
        return emitter;
    }

    /**
     * 手动触发向指定直播间和老师的客户端推送当前排队人数
     * 
     * @param liveId 直播间ID
     * @param teacherId 老师ID
     * @return 操作结果
     */
    @ApiOperation("手动推送排队人数")
    @GetMapping("/push/{liveId}/{teacherId}")
    public String pushQueueCount(@PathVariable Long liveId, @PathVariable Long teacherId) {
        int currentCount = sysTeacherQueueService.getQueueCount(liveId, teacherId);
        queueCountSseEmitterService.sendQueueCount(liveId, teacherId, currentCount);
        return "Queue count " + currentCount + " pushed to liveId: " + liveId + ", teacherId: " + teacherId;
    }
}