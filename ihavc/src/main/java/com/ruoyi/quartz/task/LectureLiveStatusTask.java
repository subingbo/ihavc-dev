package com.ruoyi.quartz.task;

import com.ruoyi.common.utils.DateUtils;
import com.ruoyi.system.domain.SysLectureLives;
import com.ruoyi.system.mapper.SysLectureLivesMapper;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import java.util.Date;
import java.util.List;

@Component("lectureLiveStatusTask")
public class LectureLiveStatusTask {

    private static final Logger log = LoggerFactory.getLogger(LectureLiveStatusTask.class);

    @Autowired
    private SysLectureLivesMapper sysLectureLivesMapper;

    /**
     * 检查高校直播宣讲会状态定时任务
     * 根据开播时间和结束时间自动更新直播状态
     * 状态：未开始 -> 直播中 -> 已结束
     */
    public void checkLectureLiveStatusTask() {
        log.info("开始执行高校直播宣讲会状态检查任务");
        Date now = DateUtils.getNowDate();

        // 查询所有直播（包括已结束的，以便确认状态是否需要更新）
        List<SysLectureLives> lectureLivesList = sysLectureLivesMapper.selectSysLectureLivesList(new SysLectureLives());

        for (SysLectureLives lectureLive : lectureLivesList) {
            String currentStatus = lectureLive.getStatus();
            String newStatus = calculateStatus(lectureLive, now);

            // 状态有变化时更新
            if (!newStatus.equals(currentStatus)) {
                SysLectureLives updateLive = new SysLectureLives();
                updateLive.setId(lectureLive.getId());
                updateLive.setStatus(newStatus);
                updateLive.setUpdateTime(now);
                sysLectureLivesMapper.updateSysLectureLives(updateLive);
                log.info("高校直播宣讲会[{}]状态从{}更新为{}", lectureLive.getId(), currentStatus, newStatus);
            }
        }
        log.info("高校直播宣讲会状态检查任务执行完成");
    }

    /**
     * 根据时间计算直播状态
     * @param lectureLive 直播信息
     * @param now 当前时间
     * @return 计算后的状态
     */
    private String calculateStatus(SysLectureLives lectureLive, Date now) {
        Date startTime = lectureLive.getStartTime();
        Date endTime = lectureLive.getEndTime();

        // 如果没有设置开播时间，保持当前状态
        if (startTime == null) {
            return lectureLive.getStatus() != null ? lectureLive.getStatus() : "未开始";
        }

        // 已结束：当前时间 >= 结束时间 且 结束时间不为null
        if (endTime != null && now.after(endTime)) {
            return "已结束";
        }

        // 直播中：当前时间 >= 开播时间 且 (结束时间为空 或 当前时间 < 结束时间)
        if (now.after(startTime) || now.equals(startTime)) {
            if (endTime == null || now.before(endTime)) {
                return "直播中";
            }
        }

        // 未开播：当前时间 < 开播时间
        return "未开始";
    }
}