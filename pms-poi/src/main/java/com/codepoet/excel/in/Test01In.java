package com.codepoet.excel.in;

import cn.hutool.core.io.FileUtil;
import org.apache.poi.hssf.usermodel.HSSFCell;
import org.apache.poi.hssf.usermodel.HSSFRow;
import org.apache.poi.hssf.usermodel.HSSFSheet;
import org.apache.poi.hssf.usermodel.HSSFWorkbook;
import org.apache.poi.xssf.usermodel.XSSFCell;
import org.apache.poi.xssf.usermodel.XSSFRow;
import org.apache.poi.xssf.usermodel.XSSFSheet;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;

import java.io.File;
import java.io.FileInputStream;

/**
 * 作者 CodePoet
 */
public class Test01In {
    public static void main(String[] args) {
        //97版本
//        importExcel97();
        //03版本
        importExcel03();
    }

    private static void importExcel97() {
        //找到文档
        File file=new File("D:/test.xls");
        if (!file.exists()){
            System.out.println("文件不存在");
            return;
        }
        String extName = FileUtil.extName(file);
        if(!extName.equals("xls")){
            System.out.println("文件名不合法");
            return;
        }
        try {
            //把上面的文件构造成一个工作簿
            HSSFWorkbook workbook=new HSSFWorkbook(new FileInputStream(file));
            //从workbook里面根据索引得到sheet
            HSSFSheet sheet = workbook.getSheetAt(0);
            //得到sheet里面第一行
            int row=0;
            while (true){
                HSSFRow row1 = sheet.getRow(row++);
                if(row1==null){
                    break;
                }
                //从第一行里面得到多个单元格
                HSSFCell row1Cell1 = row1.getCell(0);
                System.out.println(new Double(row1Cell1.getNumericCellValue()).intValue());

                HSSFCell row1Cell2 = row1.getCell(1);
                System.out.println(row1Cell2.getStringCellValue());

                HSSFCell row1Cell3 = row1.getCell(2);
                System.out.println(row1Cell3.getStringCellValue());

                HSSFCell row1Cell4 = row1.getCell(3);
                System.out.println(row1Cell4.getStringCellValue());
                System.out.println("---------------------------");
            }
            //关流
            workbook.close();
        }catch (Exception e){
            e.printStackTrace();
        }
    }

    private static void importExcel03() {
        //找到文档
        File file=new File("D:/test.xlsx");
        if (!file.exists()){
            System.out.println("文件不存在");
            return;
        }
        String extName = FileUtil.extName(file);
        if(!extName.equals("xlsx")){
            System.out.println("文件名不合法");
            return;
        }
        try {
            //把上面的文件构造成一个工作簿
            XSSFWorkbook workbook=new XSSFWorkbook(new FileInputStream(file));
            //从workbook里面根据索引得到sheet
            XSSFSheet sheet = workbook.getSheetAt(0);
            //得到sheet里面第一行
            int row=0;
            while (true){
                XSSFRow row1 = sheet.getRow(row++);
                if(row1==null){
                    break;
                }
                //从第一行里面得到多个单元格
                XSSFCell row1Cell1 = row1.getCell(0);
                System.out.println(row1Cell1.getStringCellValue());

                XSSFCell row1Cell2 = row1.getCell(1);
                System.out.println(row1Cell2.getStringCellValue());

                XSSFCell row1Cell3 = row1.getCell(2);
                System.out.println(row1Cell3.getStringCellValue());

                XSSFCell row1Cell4 = row1.getCell(3);
                System.out.println(row1Cell4.getStringCellValue());
                System.out.println("---------------------------");
            }
            //关流
            workbook.close();
        }catch (Exception e){
            e.printStackTrace();
        }
    }
}
