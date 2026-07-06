package com.codepoet.excel.out;

import com.codepoet.excel.domain.Student;
import org.apache.poi.ss.util.CellRangeAddress;
import org.apache.poi.xssf.usermodel.XSSFCell;
import org.apache.poi.xssf.usermodel.XSSFRow;
import org.apache.poi.xssf.usermodel.XSSFSheet;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;

import java.io.File;
import java.io.FileOutputStream;
import java.util.ArrayList;
import java.util.List;

/**
 * 作者 CodePoet
 */
public class Test02Create {
    public static void main(String[] args) {
        List<Student> studentList=new ArrayList<>();
        for (int i = 1; i <= 100; i++) {
            studentList.add(new Student(i+"","张三"+i,i%2==0?"男":"女",(i+10)+"","武汉"+i));
        }
        createExcel03(studentList);
    }
    private static void createExcel03(List<Student> studentList) {
        try {
            //创建一个工作簿
            XSSFWorkbook workbook=new XSSFWorkbook();
            //在工作簿上创建一个sheet
            XSSFSheet sheet = workbook.createSheet("学生信息");
            //处理单元格的和并
            CellRangeAddress region=new CellRangeAddress(0,0,0,4);
            sheet.addMergedRegion(region);
            int index=0;
            //第一行
            XSSFRow row1 = sheet.createRow(index++);
            //在第一行里面创建一个单元格
            XSSFCell row1Cell1 = row1.createCell(0);
            row1Cell1.setCellValue("学生信息表");
            String [] titles={"编号","姓名","性别","年龄","地址"};
            //创建第二行
            XSSFRow row2 = sheet.createRow(index++);
            for (int i = 0; i < titles.length; i++) {
                XSSFCell row2cellX = row2.createCell(i);
                row2cellX.setCellValue(titles[i]);
            }
            //第三行到第N一行
            for (int i = 0; i < studentList.size(); i++) {
                Student student = studentList.get(i);
                //创建行
                XSSFRow row = sheet.createRow(index++);
                //创建id的cell
                XSSFCell cell0 = row.createCell(0);
                cell0.setCellValue(student.getId());
                //创建name的cell
                XSSFCell cell1 = row.createCell(1);
                cell1.setCellValue(student.getName());
                //创建sex的cell
                XSSFCell cell2 = row.createCell(2);
                cell2.setCellValue(student.getSex());
                //创建age的cell
                XSSFCell cell3 = row.createCell(3);
                cell3.setCellValue(student.getAge());
                //创建address的cell
                XSSFCell cell4 = row.createCell(4);
                cell4.setCellValue(student.getAddress());
            }
            //写出去
            workbook.write(new FileOutputStream(new File("D:/student.xlsx")));
            workbook.close();
        }catch (Exception e){
            e.printStackTrace();
        }
        System.out.println("导出完成");
    }
}
