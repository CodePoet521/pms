package com.codepoet.pay.controller;

import com.alipay.api.AlipayApiException;
import com.alipay.api.internal.util.AlipaySignature;
import com.codepoet.pay.config.AlipayProperties;
import com.codepoet.pay.service.IPayTradeOrderService;
import lombok.extern.log4j.Log4j2;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import javax.servlet.http.HttpServletRequest;
import java.util.Enumeration;
import java.util.HashMap;
import java.util.Map;

/**
 * 描述 []
 * 作者 CodePoet
 */
@RestController
@Log4j2
public class CallBackController {

    @Autowired
    private AlipayProperties alipayProperties;

    @Autowired
    private IPayTradeOrderService payTradeOrderService;

    @RequestMapping("callback")
    public void callback(HttpServletRequest request){
        Map<String, String> data = this.getParameterMap(request);
        //验证是不是支付宝调的我
        try {
            boolean singVerified = AlipaySignature.rsaCheckV1(data, alipayProperties.getAlipayPublicKey(), alipayProperties.getCharset(), alipayProperties.getSignType());
            System.out.println(singVerified);//只有支付宝调用我们系统的接口才能去更新系统订单状态
            System.out.println("验证签名结果:"+singVerified);
            String trade_status = data.get("trade_status");
            String tradeNo = data.get("trade_no");//支付宝那边的订单号
            if(trade_status.equals("TRADE_SUCCESS")){
                //有可能是支付成功，也有可能是退费成功
                String refund_fee = data.get("refund_fee");
                if(StringUtils.hasText(refund_fee)){
                    System.out.println("退费的回调");
                }else{
                    String outTradeNo = data.get("out_trade_no");//支付宝那边的订单号
                    System.out.println("");
                    log.info("支付成功。根据【{}】修改自系统里面的订单状态",outTradeNo);
                    payTradeOrderService.paySuccess(outTradeNo,tradeNo);
                    log.info("交易成功。根据【{}】修改自系统里面的订单状态成功",outTradeNo);
                }
            }else if(trade_status.equals("TRADE_CLOSED")){
                log.info("【{}】交易关闭",tradeNo);
            }else if(trade_status.equals("TRADE_FINISHED")){
                log.info("【{}】交易完结",tradeNo);
            }else if(trade_status.equals("WAIT_BUYER_PAY")){
                log.info("【{}】交易创建 等待用户确定支付",tradeNo);
            }
        } catch (AlipayApiException e) {
            e.printStackTrace();
            //日志处理
            //如果某一个IP经常验签失败，那么可以考虑关小黑屋(封IP)
            System.out.println("验证签名出现异常");
        }
        System.out.println("有回调");
    }

    /**
     * 获取request中的参数集合转Map
     * Map<String,String> parameterMap = RequestUtil.getParameterMap(request)
     * @param request
     * @return
     */
    public Map<String, String> getParameterMap(HttpServletRequest request){
        Map<String, String> map=new HashMap<>();
        Enumeration<String> parameterNames = request.getParameterNames();
        while (parameterNames.hasMoreElements()) {
            String key = parameterNames.nextElement();
            String value = request.getParameter(key);
            map.put(key,value);
        }
        return map;
    }

}
