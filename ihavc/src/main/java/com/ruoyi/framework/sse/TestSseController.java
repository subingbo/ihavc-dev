package com.ruoyi.framework.sse;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.servlet.mvc.method.annotation.SseEmitter;

/**
 * SSE测试控制器
 * 
 * @author ruoyi
 */
@RestController
@RequestMapping("/test/sse")
public class TestSseController {

    @Autowired
    private QueueCountSseEmitterService queueCountSseEmitterService;

    /**
     * 测试SSE连接
     */
    @GetMapping("/test-connection/{liveId}/{teacherId}")
    public SseEmitter testConnection(@PathVariable Long liveId, @PathVariable Long teacherId) {
        SseEmitter emitter = queueCountSseEmitterService.createSseEmitter(liveId, teacherId);
        
        // 发送测试消息
        try {
            emitter.send(SseEmitter.event()
                .name("test")
                .data("SSE连接测试成功"));
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return emitter;
    }
    
    /**
     * 手动发送测试消息
     */
    @GetMapping("/send-test-message/{liveId}/{teacherId}")
    public String sendTestMessage(@PathVariable Long liveId, @PathVariable Long teacherId) {
        queueCountSseEmitterService.sendQueueCount(liveId, teacherId, 999);
        return "Test message sent to liveId: " + liveId + ", teacherId: " + teacherId;
    }
}