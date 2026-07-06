package com.codepoet.pay.utils;

import cn.hutool.core.lang.Assert;
import com.codepoet.pay.domain.PayTradeOrder;
import com.codepoet.pay.domain.PayTradeOrderItem;
import org.apache.ibatis.io.Resources;
import org.apache.poi.xssf.usermodel.XSSFRow;
import org.apache.poi.xssf.usermodel.XSSFSheet;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;

import java.io.IOException;
import java.io.InputStream;
import java.util.List;

/**
 * 描述 []
 * 作者 CodePoet
 */
public class ExportOrderUtils {
    /**
     * 导出订单和详情详情数据
     * @param payTradeOrder
     * @param payTradeOrderItems
     * @return
     */
    public static XSSFWorkbook exportOrderExcel(PayTradeOrder payTradeOrder, List<PayTradeOrderItem> payTradeOrderItems) {
        //得到工作簿模板流
        InputStream inputStream = null;
        //构造工作簿
        XSSFWorkbook workbook = null;
        try {
            inputStream = Resources.getResourceAsStream("order_temp.xlsx");
            workbook = new XSSFWorkbook(inputStream);
            //得到sheet
            XSSFSheet sheet = workbook.getSheetAt(0);
            //得到第一行并设置值
            sheet.getRow(0).getCell(0).setCellValue(payTradeOrder.getSubject());
            //第二行
            sheet.getRow(1).getCell(1).setCellValue(payTradeOrder.getCreateTime().toLocaleString());
            sheet.getRow(1).getCell(3).setCellValue(payTradeOrder.getTotalAmount().toString());
            sheet.getRow(1).getCell(5).setCellValue(payTradeOrder.getReceivableAmount().toString());
            //第三行
            sheet.getRow(2).getCell(1).setCellValue(payTradeOrder.getOwnerId().toString());
            sheet.getRow(2).getCell(3).setCellValue(payTradeOrder.getOwnerName());
            sheet.getRow(2).getCell(5).setCellValue(payTradeOrder.getWithholdAmount().toString());

            int index=5;
            int seq=1;
            Assert.notEmpty(payTradeOrderItems,"订单详情不能为空");
            for (PayTradeOrderItem payTradeOrderItem : payTradeOrderItems) {
                XSSFRow row = sheet.getRow(index);
                if(row==null){
                    row=sheet.createRow(index);
                }
                index++;
                row.getCell(0).setCellValue(seq++);
                row.getCell(1).setCellValue(payTradeOrderItem.getOrderId());
                row.getCell(2).setCellValue(payTradeOrderItem.getItemName());
                row.getCell(3).setCellValue(payTradeOrderItem.getPrice().toString());
                row.getCell(4).setCellValue(payTradeOrderItem.getNum());
                row.getCell(5).setCellValue(payTradeOrderItem.getAmt().toString());
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
        return workbook;
    }
}
