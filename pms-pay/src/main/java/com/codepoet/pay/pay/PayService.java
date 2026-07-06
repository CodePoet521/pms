package com.codepoet.pay.pay;

import cn.hutool.core.lang.Assert;
import cn.hutool.json.JSONUtil;
import com.alipay.api.*;
import com.alipay.api.request.*;
import com.alipay.api.response.*;
import com.codepoet.pay.config.AlipayProperties;
import lombok.extern.log4j.Log4j2;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import org.springframework.util.StringUtils;

import javax.annotation.PostConstruct;
import java.util.HashMap;
import java.util.Map;

@Log4j2
@Component
public class PayService {

    @Autowired
    private AlipayProperties properties;

    // 支付宝客户端
    private AlipayClient alipayClient;

    @PostConstruct
    public void init() {
        alipayClient = new DefaultAlipayClient(
                properties.getOpenApiDomain(),
                properties.getAppId(),
                properties.getPrivateKey(),
                "json",
                properties.getCharset(),
                properties.getAlipayPublicKey(),
                properties.getSignType()
        );
    }

    /**
     * 发起支付，返回二维码
     */
    public Map<String, Object> pay(String outTradeNo, String subject,
                                   String totalAmount, String undiscountableAmount, String notifyUrl) {
        Assert.notNull(outTradeNo, "订单号不能为空");
        Assert.notNull(subject, "标题不能为空");
        Assert.notNull(totalAmount, "金额不能为空");

        Map<String, Object> data = new HashMap<>();

        try {
            AlipayTradePrecreateRequest request = new AlipayTradePrecreateRequest();
            request.setNotifyUrl(notifyUrl);

            // 构建业务参数
            Map<String, Object> bizContent = new HashMap<>();
            bizContent.put("out_trade_no", outTradeNo);
            bizContent.put("subject", subject);
            bizContent.put("total_amount", totalAmount);
            bizContent.put("timeout_express", properties.getTimeoutExpress());

            if (StringUtils.hasText(undiscountableAmount)) {
                bizContent.put("undiscountable_amount", undiscountableAmount);
            }

            // 使用Hutool的JSONUtil转换Map为JSON字符串
            request.setBizContent(JSONUtil.toJsonStr(bizContent));

            AlipayTradePrecreateResponse response = alipayClient.execute(request);

            if (response.isSuccess()) {
                log.info("支付宝预下单成功");
                data.put("code", 200);
                data.put("msg", "支付宝预下单成功");
                data.put("qrCode", response.getQrCode());
                data.put("outTradeNo", response.getOutTradeNo());
            } else {
                log.error("支付宝预下单失败: {}", response.getSubMsg());
                data.put("code", 500);
                data.put("msg", "支付宝预下单失败: " + response.getSubMsg());
            }
        } catch (AlipayApiException e) {
            log.error("支付宝预下单异常", e);
            data.put("code", 500);
            data.put("msg", "系统异常: " + e.getMessage());
        }

        return data;
    }

    /**
     * 根据商户订单号查询
     */
    public Map<String, Object> queryPayByOutTradeNo(String outTradeNo) {
        Assert.notNull(outTradeNo, "系统订单号不能为空");
        Map<String, Object> data = new HashMap<>();

        try {
            AlipayTradeQueryRequest request = new AlipayTradeQueryRequest();

            Map<String, Object> bizContent = new HashMap<>();
            bizContent.put("out_trade_no", outTradeNo);
            request.setBizContent(JSONUtil.toJsonStr(bizContent));

            AlipayTradeQueryResponse response = alipayClient.execute(request);

            if (response.isSuccess()) {
                log.info("查询订单成功，交易状态: {}", response.getTradeStatus());
                data.put("code", 200);
                data.put("msg", "查询成功");
                data.put("tradeStatus", response.getTradeStatus());
                data.put("tradeNo", response.getTradeNo());
                data.put("outTradeNo", response.getOutTradeNo());
                data.put("totalAmount", response.getTotalAmount());
                data.put("buyerUserId", response.getBuyerUserId());
            } else {
                log.error("查询订单失败: {}", response.getSubMsg());
                data.put("code", 500);
                data.put("msg", "查询失败: " + response.getSubMsg());
            }
        } catch (AlipayApiException e) {
            log.error("查询订单异常", e);
            data.put("code", 500);
            data.put("msg", "系统异常: " + e.getMessage());
        }

        return data;
    }

    /**
     * 根据支付宝交易号查询
     */
    public Map<String, Object> queryPayByTradeNo(String tradeNo) {
        Assert.notNull(tradeNo, "支付宝订单号不能为空");
        Map<String, Object> data = new HashMap<>();

        try {
            AlipayTradeQueryRequest request = new AlipayTradeQueryRequest();

            Map<String, Object> bizContent = new HashMap<>();
            bizContent.put("trade_no", tradeNo);
            request.setBizContent(JSONUtil.toJsonStr(bizContent));

            AlipayTradeQueryResponse response = alipayClient.execute(request);

            if (response.isSuccess()) {
                log.info("查询订单成功，交易状态: {}", response.getTradeStatus());
                data.put("code", 200);
                data.put("msg", "查询成功");
                data.put("tradeStatus", response.getTradeStatus());
                data.put("tradeNo", response.getTradeNo());
                data.put("outTradeNo", response.getOutTradeNo());
                data.put("totalAmount", response.getTotalAmount());
            } else {
                log.error("查询订单失败: {}", response.getSubMsg());
                data.put("code", 500);
                data.put("msg", "查询失败: " + response.getSubMsg());
            }
        } catch (AlipayApiException e) {
            log.error("查询订单异常", e);
            data.put("code", 500);
            data.put("msg", "系统异常: " + e.getMessage());
        }

        return data;
    }

    /**
     * 退款
     */
    public Map<String, Object> refund(String outTradeNo, String refundAmount,
                                      String outRequestNo, String refundReason, String notifyUrl) {
        Assert.notBlank(outTradeNo, "系统订单号不能为空");
        Assert.notBlank(refundAmount, "退款金额不能为空");
        Assert.notBlank(refundReason, "退款原因不能为空");

        Map<String, Object> data = new HashMap<>();

        try {
            AlipayTradeRefundRequest request = new AlipayTradeRefundRequest();

            if (StringUtils.hasText(notifyUrl)) {
                request.setNotifyUrl(notifyUrl);
            }

            Map<String, Object> bizContent = new HashMap<>();
            bizContent.put("out_trade_no", outTradeNo);
            bizContent.put("refund_amount", refundAmount);
            bizContent.put("refund_reason", refundReason);

            if (StringUtils.hasText(outRequestNo)) {
                bizContent.put("out_request_no", outRequestNo);
            }

            request.setBizContent(JSONUtil.toJsonStr(bizContent));

            AlipayTradeRefundResponse response = alipayClient.execute(request);

            if (response.isSuccess()) {
                log.info("支付宝退款成功");
                data.put("code", 200);
                data.put("msg", "支付宝退款成功");
                data.put("refundFee", response.getRefundFee());
                data.put("tradeNo", response.getTradeNo());
            } else {
                log.error("支付宝退款失败: {}", response.getSubMsg());
                data.put("code", 500);
                data.put("msg", "支付宝退款失败: " + response.getSubMsg());
            }
        } catch (AlipayApiException e) {
            log.error("支付宝退款异常", e);
            data.put("code", 500);
            data.put("msg", "系统异常: " + e.getMessage());
        }

        return data;
    }
}