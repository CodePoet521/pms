package com.codepoet.pay.service.impl;

import com.codepoet.common.utils.DateUtils;
import com.codepoet.pay.domain.PayDeposit;
import com.codepoet.pay.mapper.PayDepositMapper;
import com.codepoet.pay.service.IPayDepositService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 押金管理Service业务层处理
 * 
 * @author CodePoet
 * @date 2024-01-15
 */
@Service
public class PayDepositServiceImpl implements IPayDepositService 
{
    @Autowired
    private PayDepositMapper payDepositMapper;

    /**
     * 查询押金管理
     * 
     * @param id 押金管理主键
     * @return 押金管理
     */
    @Override
    public PayDeposit selectPayDepositById(Long id)
    {
        return payDepositMapper.selectPayDepositById(id);
    }

    /**
     * 查询押金管理列表
     * 
     * @param payDeposit 押金管理
     * @return 押金管理
     */
    @Override
    public List<PayDeposit> selectPayDepositList(PayDeposit payDeposit)
    {
        return payDepositMapper.selectPayDepositList(payDeposit);
    }

    /**
     * 新增押金管理
     * 
     * @param payDeposit 押金管理
     * @return 结果
     */
    @Override
    public int insertPayDeposit(PayDeposit payDeposit)
    {
        payDeposit.setCreateTime(DateUtils.getNowDate());
        return payDepositMapper.insertPayDeposit(payDeposit);
    }

    /**
     * 修改押金管理
     * 
     * @param payDeposit 押金管理
     * @return 结果
     */
    @Override
    public int updatePayDeposit(PayDeposit payDeposit)
    {
        payDeposit.setUpdateTime(DateUtils.getNowDate());
        return payDepositMapper.updatePayDeposit(payDeposit);
    }

    /**
     * 批量删除押金管理
     * 
     * @param ids 需要删除的押金管理主键
     * @return 结果
     */
    @Override
    public int deletePayDepositByIds(Long[] ids)
    {
        return payDepositMapper.deletePayDepositByIds(ids);
    }

    /**
     * 删除押金管理信息
     * 
     * @param id 押金管理主键
     * @return 结果
     */
    @Override
    public int deletePayDepositById(Long id)
    {
        return payDepositMapper.deletePayDepositById(id);
    }
}
