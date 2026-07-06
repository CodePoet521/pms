package com.codepoet.excel.out;

import org.apache.poi.hssf.usermodel.HSSFCell;
import org.apache.poi.hssf.usermodel.HSSFRow;
import org.apache.poi.hssf.usermodel.HSSFSheet;
import org.apache.poi.hssf.usermodel.HSSFWorkbook;
import org.apache.poi.xssf.usermodel.XSSFCell;
import org.apache.poi.xssf.usermodel.XSSFRow;
import org.apache.poi.xssf.usermodel.XSSFSheet;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;

import java.io.File;
import java.io.FileOutputStream;

/**
 * 作者 CodePoet
 */
public class Test01Create {
    public static void main(String[] args) {
        //97版本
//        createExcel97();
        //03版本
        createExcel03();
    }

    private static void createExcel97() {
        try {
            //1.创建一个工作簿
            HSSFWorkbook workbook=new HSSFWorkbook();
            //2.在这个工作簿上创建一个sheet
            HSSFSheet sheet = workbook.createSheet("我是表格的名字");
            //3.在这个sheet上创建一行
            int row=0;
            HSSFRow row1 = sheet.createRow(row++);
            //4.在row1上创建多个单元格
            HSSFCell row1cell1 = row1.createCell(0);
            //在单元格上放内容
            row1cell1.setCellValue(1);

            HSSFCell row1cell2 = row1.createCell(1);
            row1cell2.setCellValue("小明");

            HSSFCell row1cell3 = row1.createCell(2);
            row1cell3.setCellValue("男");

            HSSFCell row1cell4 = row1.createCell(3);
            row1cell4.setCellValue("武汉");

            //保存到硬盘
//            workbook.write(new File("D:/test.xls"));
            workbook.write(new FileOutputStream(new File("D:/test.xls")));
            workbook.close();
        }catch (Exception e){
            e.printStackTrace();
        }
        System.out.println("导出完成");

    }

    private static void createExcel03() {
        try {
            //创建一个工作簿
            XSSFWorkbook workbook=new XSSFWorkbook();
            //在工作簿上创建一个sheet
            XSSFSheet sheet = workbook.createSheet("学生信息");
            //在sheet上创建一个row
            int row=0;
            {
                XSSFRow row1 = sheet.createRow(row++);
                //在row1里面创建 多个单元格并设置值
                XSSFCell row1Cell1 = row1.createCell(0);
                row1Cell1.setCellValue("1");
                XSSFCell row1Cell2 = row1.createCell(1);
                row1Cell2.setCellValue("小明");
                XSSFCell row1Cell3 = row1.createCell(2);
                row1Cell3.setCellValue("男");
                XSSFCell row1Cell4 = row1.createCell(3);
                row1Cell4.setCellValue("武汉");
            }
            {
                XSSFRow row1 = sheet.createRow(row++);
                //在row1里面创建 多个单元格并设置值
                XSSFCell row1Cell1 = row1.createCell(0);
                row1Cell1.setCellValue("2");
                XSSFCell row1Cell2 = row1.createCell(1);
                row1Cell2.setCellValue("小丽");
                XSSFCell row1Cell3 = row1.createCell(2);
                row1Cell3.setCellValue("女");
                XSSFCell row1Cell4 = row1.createCell(3);
                row1Cell4.setCellValue("武汉");
            }
            //写出去
            workbook.write(new FileOutputStream(new File("D:/test.xlsx")));
            workbook.close();
        }catch (Exception e){
            e.printStackTrace();
        }
        System.out.println("导出完成");
    }
}
