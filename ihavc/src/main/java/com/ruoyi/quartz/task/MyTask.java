package com.ruoyi.quartz.task;


import org.springframework.stereotype.Component;

@Component
public class MyTask {

    public void checkLiveStatusTask() {
        System.out.println("执行定时任务1");
    }
}
