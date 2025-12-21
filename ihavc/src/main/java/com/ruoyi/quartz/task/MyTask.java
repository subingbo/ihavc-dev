package com.ruoyi.quartz.task;

import com.ruoyi.system.domain.LiveRoom;
import com.ruoyi.system.mapper.LiveRoomMapper;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import java.time.LocalDateTime;
import java.util.List;

@Component("myTask")
public class MyTask {

    private static final Logger log = LoggerFactory.getLogger(MyTask.class);

    @Autowired
    private LiveRoomMapper liveRoomMapper;

    /**
     * 检查直播间状态定时任务
     * 根据开播时间和结束时间自动更新直播间状态
     * 状态：0未开播 1直播中 2直播结束
     */
    public void checkLiveStatusTask() {
        log.info("开始执行直播间状态检查任务");
        LocalDateTime now = LocalDateTime.now();

        // 查询所有未结束的直播间（状态为0或1）
        LiveRoom query = new LiveRoom();
        List<LiveRoom> liveRoomList = liveRoomMapper.selectLiveRoomList(query);

        for (LiveRoom liveRoom : liveRoomList) {
            Long currentStatus = liveRoom.getStatus();
            Long newStatus = calculateStatus(liveRoom, now);

            // 状态有变化时更新
            if (!newStatus.equals(currentStatus)) {
                LiveRoom updateRoom = new LiveRoom();
                updateRoom.setId(liveRoom.getId());
                updateRoom.setStatus(newStatus);
                liveRoomMapper.updateLiveRoom(updateRoom);
                log.info("直播间[{}]状态从{}更新为{}", liveRoom.getId(), currentStatus, newStatus);
            }
        }
        log.info("直播间状态检查任务执行完成");
    }

    /**
     * 根据时间计算直播间状态
     * @param liveRoom 直播间信息
     * @param now 当前时间
     * @return 计算后的状态
     */
    private Long calculateStatus(LiveRoom liveRoom, LocalDateTime now) {
        LocalDateTime startTime = liveRoom.getStartTime();
        LocalDateTime endTime = liveRoom.getEndTime();

        // 如果没有设置开播时间，保持当前状态
        if (startTime == null) {
            return liveRoom.getStatus() != null ? liveRoom.getStatus() : 0L;
        }

        // 已结束：当前时间 >= 结束时间
        if (endTime != null && !now.isBefore(endTime)) {
            return 2L;
        }

        // 直播中：当前时间 >= 开播时间 且 当前时间 < 结束时间
        if (!now.isBefore(startTime)) {
            return 1L;
        }

        // 未开播：当前时间 < 开播时间
        return 0L;
    }
}
