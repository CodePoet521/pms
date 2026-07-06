package com.codepoet.pay.service;

import com.codepoet.pay.domain.PayTradeOrder;
import com.codepoet.pay.domain.PayTradeOrderItem;
import com.codepoet.pay.dto.PayTradeOrderDTO;

import java.util.List;

/**
 * 支付订单Service接口
 * 
 * @author CodePoet
 * @date 2024-01-19
 */
public interface IPayTradeOrderService 
{
    /**
     * 查询支付订单
     * 
     * @param id 支付订单主键
     * @return 支付订单
     */
     PayTradeOrder selectPayTradeOrderById(String id);

    /**
     * 查询支付订单列表
     * 
     * @param payTradeOrder 支付订单
     * @return 支付订单集合
     */
     List<PayTradeOrder> selectPayTradeOrderList(PayTradeOrder payTradeOrder);

    /**
     * 收银台--保存订单
     * @param payTradeOrderDTO
     * @return
     */
    int addPayTradeOrder(PayTradeOrderDTO payTradeOrderDTO);

    /**
     * 根据主订单ID查询订单详情
     * @param id
     * @return
     */
    List<PayTradeOrderItem> queryTradeOrderItemByTradeId(String id);

    /**
     *
     * @param outTradeNo
     * @param tradeNo
     */
    void paySuccess(String outTradeNo, String tradeNo);
}
