package com.ruoyi.quartz.task;

import com.ruoyi.system.domain.SysMidshcoolLecture;
import com.ruoyi.system.mapper.SysMidshcoolLectureMapper;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import java.time.LocalDateTime;
import java.util.Date;
import java.util.List;

@Component("midshcoolLectureTask")
public class MidshcoolLectureTask {

    private static final Logger log = LoggerFactory.getLogger(MidshcoolLectureTask.class);

    @Autowired
    private SysMidshcoolLectureMapper sysMidshcoolLectureMapper;

    /**
     * 检查中学讲座状态定时任务
     * 根据开始时间和结束时间自动更新中学讲座状态
     * 状态：报名咨询会 活动进行中 活动已结束
     */
    public void checkLectureStatusTask() {
        log.info("开始执行中学讲座状态检查任务");
        LocalDateTime now = LocalDateTime.now();

        // 查询所有中学讲座（状态可能需要更新的）
        SysMidshcoolLecture query = new SysMidshcoolLecture();
        List<SysMidshcoolLecture> lectureList = sysMidshcoolLectureMapper.selectSysMidshcoolLectureList(query);

        for (SysMidshcoolLecture lecture : lectureList) {
            String currentStatus = lecture.getStatus();
            String newStatus = calculateStatus(lecture, now);

            // 状态有变化时更新
            if (!newStatus.equals(currentStatus)) {
                SysMidshcoolLecture updateLecture = new SysMidshcoolLecture();
                updateLecture.setId(lecture.getId());
                updateLecture.setStatus(newStatus);
                sysMidshcoolLectureMapper.updateSysMidshcoolLecture(updateLecture);
                log.info("中学讲座[{}]状态从{}更新为{}", lecture.getId(), currentStatus, newStatus);
            }
        }
        log.info("中学讲座状态检查任务执行完成");
    }

    /**
     * 根据时间计算中学讲座状态
     * @param lecture 讲座信息
     * @param now 当前时间
     * @return 计算后的状态
     */
    private String calculateStatus(SysMidshcoolLecture lecture, LocalDateTime now) {
        Date startTime = lecture.getStartTime();
        Date endTime = lecture.getEndTime();
        Date registrationDeadline = lecture.getRegistrationDeadline();

        // 将Date转换为LocalDateTime
        LocalDateTime localStartTime = null;
        LocalDateTime localEndTime = null;
        LocalDateTime localRegistrationDeadline = null;
        
        if (startTime != null) {
            localStartTime = startTime.toInstant().atZone(java.time.ZoneId.systemDefault()).toLocalDateTime();
        }
        if (endTime != null) {
            localEndTime = endTime.toInstant().atZone(java.time.ZoneId.systemDefault()).toLocalDateTime();
        }
        if (registrationDeadline != null) {
            localRegistrationDeadline = registrationDeadline.toInstant().atZone(java.time.ZoneId.systemDefault()).toLocalDateTime();
        }
        
        // 活动已结束：活动结束时间存在且当前时间 >= 结束时间
        if (localEndTime != null && !now.isBefore(localEndTime)) {
            return "3";
        }
        
        // 活动进行中：开始时间存在且当前时间 >= 开始时间，
        // 并且（结束时间不存在 或 当前时间 < 结束时间）
        if (localStartTime != null && !now.isBefore(localStartTime) && 
            (localEndTime == null || now.isBefore(localEndTime))) {
            return "2";
        }
        
        // 报名已结束：设置了报名截止时间，开始时间存在，
        // 当前时间 > 报名截止时间 且 当前时间 < 开始时间
        if (localRegistrationDeadline != null && localStartTime != null && 
            now.isAfter(localRegistrationDeadline) && now.isBefore(localStartTime)) {
            return "1";
        }
        
        // 报名咨询会：其他情况下，默认为报名咨询会
        return "0";
    }
}