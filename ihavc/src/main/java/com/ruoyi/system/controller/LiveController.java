package com.ruoyi.system.controller;

import com.ruoyi.common.core.controller.BaseController;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.common.core.page.TableDataInfo;
import com.ruoyi.system.domain.LiveRecording;
import com.ruoyi.system.domain.LiveRoom;
import com.ruoyi.system.mapper.LiveRoomMapper;
import com.ruoyi.system.service.impl.LiveRecordingService;
import com.ruoyi.system.service.impl.LiveStreamService;
import com.ruoyi.system.service.impl.LivePublishService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

import static com.ruoyi.common.core.domain.AjaxResult.error;
import static com.ruoyi.common.core.domain.AjaxResult.success;

@RestController
@RequestMapping("/api/live")
@Slf4j
public class LiveController extends BaseController {

    @Autowired
    private LiveStreamService liveStreamService;

    @Autowired
    private LiveRecordingService recordingService;

    @Autowired
    private LiveRoomMapper liveRoomMapper;

    @Autowired
    private LivePublishService livePublishService;

    /**
     * 创建直播间
     */
    @PostMapping("/room")
    public AjaxResult createLiveRoom(@RequestBody LiveRoom liveRoom) {
        try {
            LiveRoom createdRoom = liveStreamService.createLiveRoom(liveRoom);
            return success(createdRoom);
        } catch (Exception e) {
            log.error("创建直播间异常", e);
            return error("创建直播间异常");
        }
    }

    /**
     * 获取直播间的详情
     */
    @GetMapping("/room/{roomId}")
    public AjaxResult getLiveRoom(@PathVariable Long roomId) {
        try {
            LiveRoom liveRoom = liveRoomMapper.selectLiveRoomById(roomId);
            if (liveRoom == null) {
                return error("没找到");
            }
            liveStreamService.applyPlaybackUrls(liveRoom);
            return success(liveRoom);
        } catch (Exception e) {
            log.error("获取直播间详情异常", e);
            return error("获取直播间详情异常");
        }
    }

    /**
     * 开始直播
     */
    @PostMapping("/room/{roomId}/start")
    public AjaxResult startLiveStream(@PathVariable Long roomId) {
        try {
            LiveRoom liveRoom = liveStreamService.startLiveStream(roomId);
            return success(liveRoom);
        } catch (IllegalArgumentException e) {
            return error("Bad Request");
        } catch (Exception e) {
            log.error("开始直播异常", e);
            return error("开始直播异常");
        }
    }

    /**
     * 结束直播
     */
    @PostMapping("/room/{roomId}/end")
    public AjaxResult endLiveStream(@PathVariable Long roomId) {
        try {
            LiveRoom liveRoom = liveStreamService.endLiveStream(roomId);
            return success(liveRoom);
        } catch (IllegalArgumentException e) {
            return error("Bad Request");
        } catch (Exception e) {
            log.error("结束直播异常", e);
            return error("结束直播异常");
        }
    }

    /**
     * 获取活跃直播间列表
     */
    @GetMapping("/rooms/active")
    public TableDataInfo getActiveLiveRooms(
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "10") int size) {
        try {
            List<LiveRoom> rooms = liveStreamService.getActiveLiveRooms(page, size);
            return getDataTable(rooms);
        } catch (Exception e) {
            log.error("获取活跃直播间列表异常", e);
            TableDataInfo tableDataInfo = new TableDataInfo();
            tableDataInfo.setCode(500);
            tableDataInfo.setMsg("获取活跃直播间列表异常");
            return  tableDataInfo;
        }
    }

    /**
     * 获取热门直播间
     */
    @GetMapping("/rooms/hot")
    public TableDataInfo getHotLiveRooms(
            @RequestParam(defaultValue = "10") int limit) {
        try {
            List<LiveRoom> rooms = liveStreamService.getHotLiveRooms(limit);
            return getDataTable(rooms);
        } catch (Exception e) {
            log.error("获取热门直播间异常", e);
            TableDataInfo tableDataInfo = new TableDataInfo();
            tableDataInfo.setCode(500);
            tableDataInfo.setMsg("获取热门直播间异常");
            return tableDataInfo;
        }
    }

    /**
     * 增加观看人数
     */
    @PostMapping("/room/{roomId}/view")
    public AjaxResult incrementViewCount(@PathVariable Long roomId) {
        try {
            liveStreamService.incrementViewCount(roomId);
            return success();
        } catch (Exception e) {
            log.error("增加观看人数异常", e);
            return error("增加观看人数异常");
        }
    }

    /**
     * 开始录制直播
     */
    @PostMapping("/room/{roomId}/record/start")
    public AjaxResult startRecording(@PathVariable Long roomId) {
        try {
            LiveRecording recording = recordingService.startRecording(roomId);
            return success(recording);
        } catch (IllegalArgumentException e) {
            return error("Bad Request");
        } catch (Exception e) {
            log.error("开始录制直播异常", e);
            return error("开始录制直播异常");
        }
    }

    /**
     * 停止录制直播
     */
    @PostMapping("/record/{recordingId}/stop")
    public AjaxResult stopRecording(@PathVariable Long recordingId) {
        try {
            LiveRecording recording = recordingService.stopRecording(recordingId);
            return success(recording);
        } catch (IllegalArgumentException e) {
            return error("Bad Request");
        } catch (Exception e) {
            log.error("停止录制直播异常", e);
            return error("停止录制直播异常");
        }
    }

    /**
     * 可推流的直播间列表（需登录）
     */
    @GetMapping("/publish/rooms")
    public AjaxResult listPublishRooms() {
        return success(livePublishService.listRooms());
    }

    /**
     * 开始推流。默认 browser：由用户设备推流。source=server-test 才在服务器起 ffmpeg 测试彩条。
     */
    @PostMapping("/room/{roomId}/publish/start")
    public AjaxResult startPublish(@PathVariable Long roomId,
            @RequestParam(value = "source", defaultValue = "browser") String source) {
        return success(livePublishService.startPublish(roomId, source));
    }

    /**
     * 停止该房间的 ffmpeg 推流
     */
    @PostMapping("/room/{roomId}/publish/stop")
    public AjaxResult stopPublish(@PathVariable Long roomId) {
        return success(livePublishService.stopPublish(roomId));
    }

    /**
     * 查询该房间 ffmpeg 推流状态
     */
    @GetMapping("/room/{roomId}/publish/status")
    public AjaxResult publishStatus(@PathVariable Long roomId) {
        return success(livePublishService.getPublishStatus(roomId));
    }

    /**
     * 获取直播回放列表
     */
    @GetMapping("/room/{roomId}/recordings")
    public TableDataInfo getRecordings(
            @PathVariable Long roomId,
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "10") int size) {
        try {
            List<LiveRecording> recordings = recordingService.getRecordings(roomId, page, size);
            return getDataTable(recordings);
        } catch (Exception e) {
            log.error("获取直播回放列表异常", e);
            TableDataInfo tableDataInfo = new TableDataInfo();
            tableDataInfo.setCode(500);
            tableDataInfo.setMsg("获取直播回放列表异常");
            return tableDataInfo;
        }
    }
}
