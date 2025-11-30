package com.ruoyi.system.controller;

import com.ruoyi.system.service.impl.OldLiveStreamService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import java.util.HashMap;
import java.util.Map;

@Slf4j
@RestController
@RequestMapping("/api/live")
public class OldLiveStreamController {

    private final OldLiveStreamService oldLiveStreamService;

    public OldLiveStreamController(OldLiveStreamService oldLiveStreamService) {
        this.oldLiveStreamService = oldLiveStreamService;
    }

    /**
     * 开始直播（可选择引擎）
     */
    @PostMapping("/start")
    public ResponseEntity<Map<String, Object>> startLive(
            @RequestParam String engineType,
            @RequestParam String streamKey,
            @RequestParam(defaultValue = "/dev/video0") String videoSource,
            @RequestParam(defaultValue = "1280x720") String resolution) {

        Map<String, Object> result = new HashMap<>();

        try {

            log.info("=== 开始调试 /api/live/start ===");
            log.info("请求参数 - engineType: {}, streamKey: {}, videoSource: {}, resolution: {}",
                    engineType, streamKey, videoSource, resolution);

            boolean success = oldLiveStreamService.startLive(engineType, streamKey, videoSource, resolution);

            if (success) {
                result.put("code", 200);
                result.put("message", "直播开始成功");
                result.put("data", Map.of(
                        "engine", engineType,
                        "streamKey", streamKey,
                        "flvUrl", oldLiveStreamService.getPlayUrl(streamKey, "flv"),
                        "hlsUrl", oldLiveStreamService.getPlayUrl(streamKey, "hls")
                ));
                log.info("返回成功响应: {}", result);
                return ResponseEntity.ok(result);
            } else {
                result.put("code", 500);
                result.put("message", "直播开始失败");
                log.warn("返回失败响应: {}", result);
                return ResponseEntity.internalServerError().body(result);
            }
        } catch (Exception e) {
            log.error("开始直播异常", e);
            result.put("code", 500);
            result.put("message", e.getMessage());
            log.error("返回异常响应: {}", result);
            return ResponseEntity.internalServerError().body(result);
        }
    }

    /**
     * 停止直播
     */
    @PostMapping("/stop")
    public ResponseEntity<Map<String, Object>> stopLive(@RequestParam String streamKey) {
        Map<String, Object> result = new HashMap<>();

        try {
            boolean success = oldLiveStreamService.stopLive(streamKey);

            if (success) {
                result.put("code", 200);
                result.put("message", "直播停止成功");
                result.put("data", Map.of("streamKey", streamKey));
                return ResponseEntity.ok(result);
            } else {
                result.put("code", 500);
                result.put("message", "直播停止失败，流可能不存在");
                return ResponseEntity.internalServerError().body(result);
            }
        } catch (Exception e) {
            log.error("停止直播异常", e);
            result.put("code", 500);
            result.put("message", "服务器内部错误");
            return ResponseEntity.internalServerError().body(result);
        }
    }

    /**
     * 获取直播状态
     */
    @GetMapping("/status/{streamKey}")
    public ResponseEntity<Map<String, Object>> getStatus(@PathVariable String streamKey) {
        Map<String, Object> result = new HashMap<>();

        try {
            // 这里需要先在LiveStreamService中添加状态检查方法
            boolean isActive = oldLiveStreamService.isStreamActive(streamKey);

            result.put("code", 200);
            result.put("message", "获取状态成功");
            result.put("data", Map.of(
                    "streamKey", streamKey,
                    "isActive", isActive,
                    "flvUrl", oldLiveStreamService.getPlayUrl(streamKey, "flv"),
                    "hlsUrl", oldLiveStreamService.getPlayUrl(streamKey, "hls")
            ));
            return ResponseEntity.ok(result);
        } catch (Exception e) {
            log.error("获取直播状态异常", e);
            result.put("code", 500);
            result.put("message", "服务器内部错误");
            return ResponseEntity.internalServerError().body(result);
        }
    }

    /**
     * 获取支持的推流引擎
     */
    @GetMapping("/engines")
    public ResponseEntity<Map<String, Object>> getEngines() {
        Map<String, Object> result = new HashMap<>();
        result.put("code", 200);
        result.put("engines", oldLiveStreamService.getAvailableEngines());
        return ResponseEntity.ok(result);
    }
}