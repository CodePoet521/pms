package com.codepoet.pay.service;

import com.codepoet.pay.domain.PayPrestore;
import com.codepoet.pay.domain.PayPrestoreAccount;

import java.util.List;

/**
 * 预存Service接口
 * 
 * @author CodePoet
 * @date 2024-01-15
 */
public interface IPayPrestoreService 
{
    /**
     * 查询预存
     * 
     * @param id 预存主键
     * @return 预存
     */
    public PayPrestore selectPayPrestoreById(Long id);

    /**
     * 查询预存列表
     * 
     * @param payPrestore 预存
     * @return 预存集合
     */
    public List<PayPrestore> selectPayPrestoreList(PayPrestore payPrestore);

    /**
     * 新增预存
     * 
     * @param payPrestore 预存
     * @return 结果
     */
    public PayPrestore insertPayPrestore(PayPrestore payPrestore);

    /**
     * 费用预存确定
     * @param id
     * @return
     */
    int confirmPay(Long id);

    /**
     * 根据业主ID查询当前业主的所有预存款
     * @param id
     * @return
     */
    PayPrestoreAccount queryPayPrestoreAccountByUserOwnerId(Long id);

    /**
     * 新增费用预存[退费]
     * @param payPrestore
     * @return
     */
    PayPrestore addRefund(PayPrestore payPrestore);

    /**
     * 费用退还确定
     * @param id
     * @return
     */
    int confirmRefund(Long id);
}
