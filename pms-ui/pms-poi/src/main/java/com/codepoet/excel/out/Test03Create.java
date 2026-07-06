package com.codepoet.excel.out;

import com.codepoet.excel.domain.Student;
import org.apache.poi.ss.usermodel.HorizontalAlignment;
import org.apache.poi.ss.usermodel.IndexedColors;
import org.apache.poi.ss.usermodel.VerticalAlignment;
import org.apache.poi.ss.util.CellRangeAddress;
import org.apache.poi.xssf.usermodel.*;

import java.io.File;
import java.io.FileOutputStream;
import java.util.ArrayList;
import java.util.List;

/**
 * 作者 CodePoet
 * 带样式
 */
public class Test03Create {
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
            //创建一个样式
            XSSFCellStyle normalStyle = normalStyle(workbook);
            XSSFCellStyle tableHeaderStyle = tableHeaderStyle(workbook);
            XSSFCellStyle titleStyle = titleStyle(workbook);
            //在工作簿上创建一个sheet
            XSSFSheet sheet = workbook.createSheet("学生信息");
            //设置默认列宽
            sheet.setDefaultColumnWidth(15);
            //设置默认行高
//            sheet.setDefaultRowHeightInPoints(15);
            //处理单元格的和并
            CellRangeAddress region=new CellRangeAddress(0,0,0,4);
            sheet.addMergedRegion(region);
            int index=0;
            //第一行
            XSSFRow row1 = sheet.createRow(index++);
            //在第一行里面创建一个单元格
            XSSFCell row1Cell1 = row1.createCell(0);
            row1Cell1.setCellStyle(titleStyle);
            row1Cell1.setCellValue("学生信息表");
            String [] titles={"编号","姓名","性别","年龄","地址"};
            //创建第二行
            XSSFRow row2 = sheet.createRow(index++);
            for (int i = 0; i < titles.length; i++) {
                XSSFCell row2cellX = row2.createCell(i);
                row2cellX.setCellStyle(tableHeaderStyle);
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
                cell0.setCellStyle(normalStyle);
                //创建name的cell
                XSSFCell cell1 = row.createCell(1);
                cell1.setCellValue(student.getName());
                cell1.setCellStyle(normalStyle);
                //创建sex的cell
                XSSFCell cell2 = row.createCell(2);
                cell2.setCellValue(student.getSex());
                cell2.setCellStyle(normalStyle);
                //创建age的cell
                XSSFCell cell3 = row.createCell(3);
                cell3.setCellValue(student.getAge());
                cell3.setCellStyle(normalStyle);
                //创建address的cell
                XSSFCell cell4 = row.createCell(4);
                cell4.setCellValue(student.getAddress());
                cell4.setCellStyle(normalStyle);
            }
            //写出去
            workbook.write(new FileOutputStream(new File("D:/student3.xlsx")));
            workbook.close();
        }catch (Exception e){
            e.printStackTrace();
        }
        System.out.println("导出完成");
    }


    /**
     * 默认样式
     * 水平和垂直居中
     */
    public static XSSFCellStyle normalStyle(XSSFWorkbook workbook){
        XSSFCellStyle cellStyle = workbook.createCellStyle();
        //设置水平居中
        cellStyle.setAlignment(HorizontalAlignment.CENTER);
        //设置垂直居中
        cellStyle.setVerticalAlignment(VerticalAlignment.CENTER);
        return cellStyle;
    }

    /**
     * 表格头的样式
     * 水平和垂直居中
     */
    public static XSSFCellStyle tableHeaderStyle(XSSFWorkbook workbook){
        XSSFCellStyle cellStyle = normalStyle(workbook);
        //创建字体
        XSSFFont font=workbook.createFont();
        font.setColor(IndexedColors.BLUE.getIndex());
        font.setBold(true);//加粗
        font.setFontHeightInPoints((short) 25);
        font.setFontName("楷体");
        //把字体给cellStyle
        cellStyle.setFont(font);
        return cellStyle;
    }

    /**
     * 标题的样式
     * 水平和垂直居中
     */
    public static XSSFCellStyle titleStyle(XSSFWorkbook workbook){
        XSSFCellStyle cellStyle = tableHeaderStyle(workbook);
        //创建字体
        XSSFFont font=cellStyle.getFont();
        font.setColor(IndexedColors.RED.getIndex());
        font.setBold(true);//加粗
        font.setItalic(true);//加粗
        font.setFontName("黑体");
        //把字体给cellStyle
        cellStyle.setFont(font);
        return cellStyle;
    }
}
