package com.codepoet.pay;

import cn.hutool.core.lang.Assert;
import com.alipay.api.response.AlipayTradePrecreateResponse;
import com.alipay.api.response.AlipayTradeQueryResponse;
import com.alipay.demo.trade.config.Configs;
import com.alipay.demo.trade.model.builder.AlipayTradePrecreateRequestBuilder;
import com.alipay.demo.trade.model.builder.AlipayTradeQueryRequestBuilder;
import com.alipay.demo.trade.model.builder.AlipayTradeRefundRequestBuilder;
import com.alipay.demo.trade.model.result.AlipayF2FPrecreateResult;
import com.alipay.demo.trade.model.result.AlipayF2FQueryResult;
import com.alipay.demo.trade.model.result.AlipayF2FRefundResult;
import com.alipay.demo.trade.service.AlipayTradeService;
import com.alipay.demo.trade.service.impl.AlipayTradeServiceImpl;
import lombok.extern.log4j.Log4j2;
import org.springframework.util.StringUtils;

import java.util.HashMap;
import java.util.Map;
/**
 * 描述 [支付工具类]
 * 作者 CodePoet
 */
@Log4j2
public class PayService {

    // 商户操作员编号，添加此参数可以为商户操作员做销售统计
    public static String operatorId = "test_operator_id";
    // (必填) 商户门店编号，通过门店号和商家后台可以配置精准到门店的折扣信息，详询支付宝技术支持
    public static String storeId = "test_store_id";

    // 支付超时，定义为120分钟
    public static String timeoutExpress;

    //应用的ID，申请时的APPID
    public static String appId;
    //SHA256withRsa对应支付宝公钥
    public static String alipayPublicKey;
    //签名方式
    public static String signType;
    //字码编码格式
    public static String charSet;

    // 支付宝当面付2.0服务
    private static AlipayTradeService tradeService;

    static {
        /** 一定要在创建AlipayTradeService之前调用Configs.init()设置默认参数
         *  Configs会读取classpath下的zfbinfo.properties文件配置信息，如果找不到该文件则确认该文件是否在classpath目录
         */
        Configs.init("zfbinfo.properties");
        timeoutExpress=Configs.getConfigs().getString("timeout-express");
        appId=Configs.getAppid();
        alipayPublicKey=Configs.getAlipayPublicKey();
        signType=Configs.getSignType();
        charSet=Configs.getConfigs().getString("charset");
        /** 使用Configs提供的默认参数
         *  AlipayTradeService可以使用单例或者为静态成员对象，不需要反复new
         */
        tradeService = new AlipayTradeServiceImpl.ClientBuilder().build();
    }


    /**
     * 发起支付 ，返回二维码
     * @param outTradeNo  (必填) 商户网站订单系统中唯一订单号，64个字符以内，只能包含字母、数字、下划线，
     * @param subject (必填) 订单标题，粗略描述用户的支付目的。如“xxx品牌xxx门店当面付扫码消费”
     * @param totalAmount (必填) 订单总金额，单位为元，不能超过1亿元
     * @param undiscountableAmount  (可选) 订单不可打折金额，可以配合商家平台配置折扣活动，如果酒水不参与打折，则将对应金额填写至此字段
     * @param notifyUrl 回调地址
     */
    public static Map<String,Object> pay(String outTradeNo, String subject,
         String totalAmount,String undiscountableAmount,  String notifyUrl
    ){
        Assert.notNull(outTradeNo,"订单号不能为空");
        Assert.notNull(subject,"标题不能为空");
        Assert.notNull(totalAmount,"金额不能为空");
        Map<String,Object> data=new HashMap<>();
        // 创建扫码支付请求builder，设置请求参数
        AlipayTradePrecreateRequestBuilder builder = new AlipayTradePrecreateRequestBuilder()
                .setSubject(subject).setTotalAmount(totalAmount).setOutTradeNo(outTradeNo)
                .setUndiscountableAmount(undiscountableAmount)
                .setOperatorId(operatorId).setStoreId(storeId)
                .setTimeoutExpress(timeoutExpress)
                .setNotifyUrl(notifyUrl)//支付宝服务器主动通知商户服务器里指定的页面http路径,根据需要设置
                ;
        AlipayF2FPrecreateResult result = tradeService.tradePrecreate(builder);
        switch (result.getTradeStatus()) {
            case SUCCESS:
                log.info("支付宝预下单成功: )");
                AlipayTradePrecreateResponse response = result.getResponse();
                data.put("code",200);
                data.put("msg","支付宝预下单成功");
                data.put("qrCode",response.getQrCode());
                break;
            case FAILED:
                log.error("支付宝预下单失败!!!");
                data.put("code",500);
                data.put("msg","支付宝预下单失败");
                break;
            case UNKNOWN:
                log.error("系统异常，预下单状态未知!!!");
                data.put("code",500);
                data.put("msg","系统异常，预下单状态未知!!!");
                break;
            default:
                log.error("不支持的交易状态，交易返回异常!!!");
                data.put("code",500);
                data.put("msg","不支持的交易状态，交易返回异常!!!");
                break;
        }
        return data;
    }


    /**
     * 根据自己系统订单号查询
     * @param outTradeNo (必填) 商户网站订单系统中唯一订单号，64个字符以内，只能包含字母、数字、下划线
     */
    public static Map<String,Object> queryPayByOutTradeNo(String outTradeNo){
        Assert.notNull(outTradeNo,"系统订单号不能为空");
        Map<String,Object> data=new HashMap<>();
        // 创建查询请求builder，设置请求参数
        AlipayTradeQueryRequestBuilder builder = new AlipayTradeQueryRequestBuilder()
                .setOutTradeNo(outTradeNo);
        queryPay(data, builder);
        return data;
    }

    /**
     * 根据支付宝的系统订单号查询
     */
    public static Map<String,Object> queryPayByTradeNo(String tradeNo){
        Assert.notNull(tradeNo,"支付宝订单号不能为空");
        Map<String,Object> data=new HashMap<>();
        // 创建查询请求builder，设置请求参数
        AlipayTradeQueryRequestBuilder builder = new AlipayTradeQueryRequestBuilder()
                .setTradeNo(tradeNo);
        queryPay(data, builder);
        return data;
    }

    private static void queryPay(Map<String, Object> data, AlipayTradeQueryRequestBuilder builder) {
        AlipayF2FQueryResult result = tradeService.queryTradeResult(builder);
        switch (result.getTradeStatus()) {
            case SUCCESS:
                log.info("查询返回该订单支付成功: )");
                AlipayTradeQueryResponse response = result.getResponse();
                log.info(response.getTradeStatus());
                data.put("code",200);
                data.put("msg","查询成功");
                data.put("state",response.getTradeStatus());
                break;
            case FAILED:
                log.error("查询返回该订单支付失败或被关闭!!!");
                data.put("code",500);
                data.put("msg","查询返回该订单支付失败或被关闭!!!");
                break;

            case UNKNOWN:
                log.error("系统异常，订单支付状态未知!!!");
                data.put("code",500);
                data.put("msg","系统异常，订单支付状态未知!!!");
                break;

            default:
                log.error("不支持的交易状态，交易返回异常!!!");
                data.put("code",500);
                data.put("msg","不支持的交易状态，交易返回异常!!!");
                break;
        }
    }


    /**
     * 退费
     * @param outTradeNo (必填) 外部订单号，需要退款交易的商户外部订单号
     * @param refundAmount (必填) 退款金额，该金额必须小于等于订单的支付金额，单位为元
     * @param outRequestNo (可选，需要支持重复退货时必填) 商户退款请求号，相同支付宝交易号下的不同退款请求号对应同一笔交易的不同退款申请，
     * @param refundReason (必填) 退款原因，可以说明用户退款原因，方便为商家后台提供统计
     * @param refundReason (必填) 退款原因，可以说明用户退款原因，方便为商家后台提供统计
     * @return notifyUrl  (可选)回调地址 如果不设置，那么就和之前这个订单的支付回调地址一样
     */
    public static Map<String,Object> refund(String outTradeNo, String refundAmount, String outRequestNo, String refundReason,String notifyUrl ) {
        Assert.notBlank(outTradeNo,"系统订单号不能为空");
        Assert.notBlank(refundAmount,"退款金额不能为空");
        Assert.notBlank(refundReason,"退款原因不能为空");
        Map<String,Object> data=new HashMap<>();
        // 创建退款请求builder，设置请求参数
        AlipayTradeRefundRequestBuilder builder = new AlipayTradeRefundRequestBuilder()
                .setOutTradeNo(outTradeNo).setRefundAmount(refundAmount).setRefundReason(refundReason)
                .setOutRequestNo(outRequestNo).setStoreId(storeId);
        if(StringUtils.hasText(notifyUrl)){
            builder.setNotifyUrl(notifyUrl);
        }
        AlipayF2FRefundResult result = tradeService.tradeRefund(builder);
        switch (result.getTradeStatus()) {
            case SUCCESS:
                log.info("支付宝退款成功: )");
                data.put("code",200);
                data.put("msg","支付宝退款成功");
                break;
            case FAILED:
                log.error("支付宝退款失败!!!");
                data.put("code",500);
                data.put("msg","支付宝退款失败");
                break;
            case UNKNOWN:
                log.error("系统异常，订单退款状态未知!!!");
                data.put("code",500);
                data.put("msg","系统异常，订单退款状态未知!!!");
                break;
            default:
                log.error("不支持的交易状态，交易返回异常!!!");
                data.put("code",500);
                data.put("msg","不支持的交易状态，交易返回异常!!!");
                break;
        }
        return data;
    }
}
