package com.ruoyi.system.read;

import com.alibaba.excel.EasyExcel;
import com.alibaba.excel.read.listener.PageReadListener;
import com.ruoyi.common.utils.file.FileUtils;
import com.ruoyi.system.domain.dto.UniversityExcelDTO;
import org.junit.Test;

public class SimpleRead {

    @Test
    public void read() {
        // 写法1：JDK8+ ,不用额外写一个DemoDataListener
        // since: 3.0.0-beta1
        String fileName = FileUtils.getPath() + "simpleWrite1760877501764.xlsx";
        // 这里默认每次会读取100条数据 然后返回过来 直接调用使用数据就行
        // 具体需要返回多少行可以在`PageReadListener`的构造函数设置
        EasyExcel.read(fileName, UniversityExcelDTO.class, new PageReadListener<UniversityExcelDTO>(dataList -> {
            for (UniversityExcelDTO demoData : dataList) {
                //log.info("读取到一条数据{}", JSON.toJSONString(demoData));
                System.out.println(demoData);
            }
        })).sheet().doRead();
    }
}
