package com.codepoet.pay.service;

import com.codepoet.pay.domain.PayDeposit;

import java.util.List;

/**
 * 押金管理Service接口
 * 
 * @author CodePoet
 * @date 2024-01-15
 */
public interface IPayDepositService 
{
    /**
     * 查询押金管理
     * 
     * @param id 押金管理主键
     * @return 押金管理
     */
    public PayDeposit selectPayDepositById(Long id);

    /**
     * 查询押金管理列表
     * 
     * @param payDeposit 押金管理
     * @return 押金管理集合
     */
    public List<PayDeposit> selectPayDepositList(PayDeposit payDeposit);

    /**
     * 新增押金管理
     * 
     * @param payDeposit 押金管理
     * @return 结果
     */
    public int insertPayDeposit(PayDeposit payDeposit);

    /**
     * 修改押金管理
     * 
     * @param payDeposit 押金管理
     * @return 结果
     */
    public int updatePayDeposit(PayDeposit payDeposit);

    /**
     * 批量删除押金管理
     * 
     * @param ids 需要删除的押金管理主键集合
     * @return 结果
     */
    public int deletePayDepositByIds(Long[] ids);

    /**
     * 删除押金管理信息
     * 
     * @param id 押金管理主键
     * @return 结果
     */
    public int deletePayDepositById(Long id);
}
