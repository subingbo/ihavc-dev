package com.ruoyi.system.write;

import com.alibaba.excel.EasyExcel;
import com.ruoyi.common.utils.file.FileUtils;
import com.ruoyi.system.domain.SysUniversity;
import com.ruoyi.system.domain.dto.UniversityExcelDTO;
import org.junit.Test;

import java.util.ArrayList;
import java.util.List;

public class SimpleWrite {

    private List<UniversityExcelDTO> data() {
//        ArrayList<String> label = new ArrayList<>();
//        ArrayList<String>  charac = new ArrayList<>();

        //new List<String>()
//        List<SysUniversity> list = ListUtils.newArrayList();
//        for (int i = 0; i < 10; i++) {
//            SysUniversity data = new SysUniversity();
//            data.setName("测试大学" + i);
//            data.setProvinceId(1000L + i);
//            data.setId(2000L + i);
//            data.setUniversityType("公办");
//            data.setDepartment("教育部");
//            data.setEucationalLevel("本科");
//            data.setProfessionalType("综合");
//            data.setAddress("测试地址" + i);
//            data.setEmail("test" + i + "@edu.com");
//            data.setPhone("1234567" + i);
//            data.setWebAddress("http://www.test" + i + ".edu.cn");
//            data.setBuildYear("2000");
//            data.setArea("1000亩");
//            data.setLeader("教育部");
//            data.setIsDeleted("0");
//            list.add(data);
//        }
        List<UniversityExcelDTO> list = new ArrayList<>();
        for (int i = 0; i < 100; i++) {
            UniversityExcelDTO data = new UniversityExcelDTO();
            data.setName("测试大学" + i);
            data.setProvinceId(1000L + i);
            data.setId(2000L + i);
            data.setUniversityType("公办");
            data.setDepartment("教育部");
            data.setEucationalLevel("本科");
            data.setProfessionalType("综合");
            data.setAddress("测试地址" + i);
            data.setEmail("test" + i + "@edu.com");
            data.setPhone("1234567" + i);
            data.setWebAddress("http://www.test" + i + ".edu.cn");
            data.setBuildYear("2000");
            data.setArea("1000亩");
            data.setLeader("教育部");
            data.setIsDeleted("0");
            list.add(data);
        }
        return list;
    }

   @Test
   public void write() {
       String fileName = FileUtils.getPath() + "simpleWrite" + System.currentTimeMillis() + ".xlsx";
       // 这里 需要指定写用哪个class去写，然后写到第一个sheet，名字为模板 然后文件流会自动关闭
       // 如果这里想使用03 则 传入excelType参数即可

       System.out.println(fileName);
       /**
        * /D:/SchoolProject/RuoYi-Vue/ruoyi-system/target/simpleWrite1760877501764.xlsx
        */

       EasyExcel.write(fileName, SysUniversity.class).sheet("1111111111").doWrite(data());
   }

}
