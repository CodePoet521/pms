package com.codepoet.pay.mapper;

import com.codepoet.pay.domain.PayOrder;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 订单项目Mapper接口
 * 
 * @author CodePoet
 * @date 2024-01-18
 */
public interface PayOrderMapper 
{
    /**
     * 查询订单项目
     * 
     * @param id 订单项目主键
     * @return 订单项目
     */
    public PayOrder selectPayOrderById(Long id);

    /**
     * 查询订单项目列表
     * 
     * @param payOrder 订单项目
     * @return 订单项目集合
     */
    public List<PayOrder> selectPayOrderList(PayOrder payOrder);

    /**
     * 新增订单项目
     * 
     * @param payOrder 订单项目
     * @return 结果
     */
    public int insertPayOrder(PayOrder payOrder);

    /**
     * 修改订单项目
     * 
     * @param payOrder 订单项目
     * @return 结果
     */
    public int updatePayOrder(PayOrder payOrder);

    /**
     * 删除订单项目
     * 
     * @param id 订单项目主键
     * @return 结果
     */
    public int deletePayOrderById(Long id);

    /**
     * 批量删除订单项目
     * 
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deletePayOrderByIds(Long[] ids);

    /**
     * 根据合同ID查询收费项目
     * @param contractId
     * @return
     */
    List<PayOrder> queryPayOrderByContractIdAndState(@Param("contractId") Long contractId, @Param("state") String state);

    /**
     * 根据ids去pay_order表里面查询新的数据
     * @param ids
     * @return
     */
    List<PayOrder> selectPayOrderListByIds(@Param("ids") List<Long> ids);

    /**
     * 批量更新pay_order里面的数据
     *
     * @param tradeIds
     */
    void updatePayOrderByOrderIds(@Param("tradeIds") List<String> tradeIds, @Param("payType") String payType);
}
