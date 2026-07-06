package com.codepoet.pay.service.impl;

import com.codepoet.common.utils.DateUtils;
import com.codepoet.pay.domain.PayPrestoreAccount;
import com.codepoet.pay.mapper.PayPrestoreAccountMapper;
import com.codepoet.pay.service.IPayPrestoreAccountService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 预存款余额账户Service业务层处理
 * 
 * @author CodePoet
 * @date 2024-01-15
 */
@Service
public class PayPrestoreAccountServiceImpl implements IPayPrestoreAccountService 
{
    @Autowired
    private PayPrestoreAccountMapper payPrestoreAccountMapper;

    /**
     * 查询预存款余额账户
     * 
     * @param id 预存款余额账户主键
     * @return 预存款余额账户
     */
    @Override
    public PayPrestoreAccount selectPayPrestoreAccountById(Long id)
    {
        return payPrestoreAccountMapper.selectPayPrestoreAccountById(id);
    }

    /**
     * 查询预存款余额账户列表
     * 
     * @param payPrestoreAccount 预存款余额账户
     * @return 预存款余额账户
     */
    @Override
    public List<PayPrestoreAccount> selectPayPrestoreAccountList(PayPrestoreAccount payPrestoreAccount)
    {
        return payPrestoreAccountMapper.selectPayPrestoreAccountList(payPrestoreAccount);
    }

    /**
     * 新增预存款余额账户
     * 
     * @param payPrestoreAccount 预存款余额账户
     * @return 结果
     */
    @Override
    public int insertPayPrestoreAccount(PayPrestoreAccount payPrestoreAccount)
    {
        payPrestoreAccount.setCreateTime(DateUtils.getNowDate());
        return payPrestoreAccountMapper.insertPayPrestoreAccount(payPrestoreAccount);
    }

    /**
     * 修改预存款余额账户
     * 
     * @param payPrestoreAccount 预存款余额账户
     * @return 结果
     */
    @Override
    public int updatePayPrestoreAccount(PayPrestoreAccount payPrestoreAccount)
    {
        payPrestoreAccount.setUpdateTime(DateUtils.getNowDate());
        return payPrestoreAccountMapper.updatePayPrestoreAccount(payPrestoreAccount);
    }

    /**
     * 批量删除预存款余额账户
     * 
     * @param ids 需要删除的预存款余额账户主键
     * @return 结果
     */
    @Override
    public int deletePayPrestoreAccountByIds(Long[] ids)
    {
        return payPrestoreAccountMapper.deletePayPrestoreAccountByIds(ids);
    }

    /**
     * 删除预存款余额账户信息
     * 
     * @param id 预存款余额账户主键
     * @return 结果
     */
    @Override
    public int deletePayPrestoreAccountById(Long id)
    {
        return payPrestoreAccountMapper.deletePayPrestoreAccountById(id);
    }
}
