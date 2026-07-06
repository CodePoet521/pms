package com.codepoet.pay.mapper;

import com.codepoet.pay.domain.PayPrestoreAccount;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 预存款余额账户Mapper接口
 * 
 * @author CodePoet
 * @date 2024-01-15
 */
public interface PayPrestoreAccountMapper 
{
    /**
     * 查询预存款余额账户
     * 
     * @param id 预存款余额账户主键
     * @return 预存款余额账户
     */
    public PayPrestoreAccount selectPayPrestoreAccountById(Long id);

    /**
     * 查询预存款余额账户列表
     * 
     * @param payPrestoreAccount 预存款余额账户
     * @return 预存款余额账户集合
     */
    public List<PayPrestoreAccount> selectPayPrestoreAccountList(PayPrestoreAccount payPrestoreAccount);

    /**
     * 新增预存款余额账户
     * 
     * @param payPrestoreAccount 预存款余额账户
     * @return 结果
     */
    public int insertPayPrestoreAccount(PayPrestoreAccount payPrestoreAccount);

    /**
     * 修改预存款余额账户
     * 
     * @param payPrestoreAccount 预存款余额账户
     * @return 结果
     */
    public int updatePayPrestoreAccount(PayPrestoreAccount payPrestoreAccount);

    /**
     * 删除预存款余额账户
     * 
     * @param id 预存款余额账户主键
     * @return 结果
     */
    public int deletePayPrestoreAccountById(Long id);

    /**
     * 批量删除预存款余额账户
     * 
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deletePayPrestoreAccountByIds(Long[] ids);

    /**
     * 根据业主ID查询业主的账号信息
     * @param feeUserId
     * @return
     */
    PayPrestoreAccount queryPayPrestoreAccountByOwnerId(@Param("ownerId") Long feeUserId);
}
