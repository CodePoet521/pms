package com.codepoet.pay.service;

import com.codepoet.pay.domain.PayOrder;

import java.util.List;

/**
 * 订单项目Service接口
 * 
 * @author CodePoet
 * @date 2024-01-18
 */
public interface IPayOrderService 
{
    /**
     * 查询订单项目列表
     * 
     * @param payOrder 订单项目
     * @return 订单项目集合
     */
     List<PayOrder> selectPayOrderList(PayOrder payOrder);

    /**
     * 添加收费项目创建订单
     * @param contractId
     * @param ids
     * @return
     */
    int addOrderNormal(Long contractId, Long[] ids);

    /**
     * 根据合同ID查询收费项目
     * @param id
     * @return
     */
    List<PayOrder> queryPayOrderByContractId(Long id);
}
