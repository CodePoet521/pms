package com.codepoet;

import cn.hutool.json.JSONObject;
import com.codepoet.pay.PayService;
import lombok.extern.log4j.Log4j2;

import java.util.Map;

/**
 * 描述 []
 * 作者 CodePoet
 */
@Log4j2
public class Test02AppPay {


    public static void main(String[] args) {
//        pay();
//        query();
        refund();
    }

    private static void refund() {
        String outTradeNo="TRADE100000006";
        String refundAmount="100";
        String refundReason="不想要了";
        String notifyUrl="http://f3vk5u.natappfree.cc/callback";
        Map<String, Object> map = PayService.refund(outTradeNo, refundAmount, null, refundReason, notifyUrl);
        System.out.println(new JSONObject(map));
    }

    /**
     * 查询
     */
    private static void query() {
        String outTradeNo="TRADE100000006";
        Map<String, Object> map = PayService.queryPayByOutTradeNo(outTradeNo);
        System.out.println(new JSONObject(map));
    }

    /**
     * 支付 测试
     */
    private static void pay() {
        String outTradeNo="TRADE100000006";
        String subject="PMS物业当面付扫码消费";
        String totalAmount="100";
        String undiscountableAmount="0";
        String notifyUrl="http://f3vk5u.natappfree.cc/callback";
        Map<String, Object> map = PayService.pay(outTradeNo, subject, totalAmount, undiscountableAmount, notifyUrl);
        System.out.println(new JSONObject(map));
    }


}
