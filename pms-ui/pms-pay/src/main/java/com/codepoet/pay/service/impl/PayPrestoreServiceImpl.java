package com.codepoet.pay.service.impl;

import cn.hutool.core.util.IdUtil;
import com.codepoet.common.constant.PmsConstants;
import com.codepoet.common.exception.ServiceException;
import com.codepoet.common.utils.DateUtils;
import com.codepoet.common.utils.SecurityUtils;
import com.codepoet.common.utils.StringUtils;
import com.codepoet.pay.domain.PayPrestore;
import com.codepoet.pay.domain.PayPrestoreAccount;
import com.codepoet.pay.mapper.PayPrestoreAccountMapper;
import com.codepoet.pay.mapper.PayPrestoreMapper;
import com.codepoet.pay.service.IPayPrestoreService;
import com.codepoet.system.service.ISysConfigService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.ObjectUtils;

import java.math.BigDecimal;
import java.util.Date;
import java.util.List;

/**
 * 预存Service业务层处理
 *
 * @author CodePoet
 * @date 2024-01-15
 */
@Service
public class PayPrestoreServiceImpl implements IPayPrestoreService {
    @Autowired
    private PayPrestoreMapper payPrestoreMapper;

    @Autowired
    private ISysConfigService sysConfigService;

    @Autowired
    private PayPrestoreAccountMapper payPrestoreAccountMapper;

    /**
     * 查询预存
     *
     * @param id 预存主键
     * @return 预存
     */
    @Override
    public PayPrestore selectPayPrestoreById(Long id) {
        return payPrestoreMapper.selectPayPrestoreById(id);
    }

    /**
     * 查询预存列表
     *
     * @param payPrestore 预存
     * @return 预存
     */
    @Override
    public List<PayPrestore> selectPayPrestoreList(PayPrestore payPrestore) {
        return payPrestoreMapper.selectPayPrestoreList(payPrestore);
    }

    /**
     * 新增预存
     *
     * @param payPrestore 预存
     * @return 结果
     */
    @Override
    @Transactional
    public PayPrestore insertPayPrestore(PayPrestore payPrestore) {
        payPrestore.setType(PmsConstants.PAY_PRESTORE_TYPE_PAY);//状态 pay refund
        payPrestore.setState(PmsConstants.PAY_ORDER_STATE_0);//订单创建
        payPrestore.setCreateTime(DateUtils.getNowDate());
        payPrestore.setCreateBy(SecurityUtils.getUsername());
        //处理前缀
        String perfix = sysConfigService.selectConfigByKey(PmsConstants.PREFIX_PAY_STORE_YC);
        if (!StringUtils.hasText(perfix)) {
            throw new ServiceException(PmsConstants.PREFIX_PAY_STORE_YC + "单号前缀ID没有配置");
        }
        payPrestore.setOrderNo(perfix + IdUtil.getSnowflakeNextIdStr());
        int i = payPrestoreMapper.insertPayPrestore(payPrestore);
        if(i<=0){
            throw new ServiceException("添加失败");
        }
        //根据业主ID查询业主的账号信息
        PayPrestoreAccount payPrestoreAccount = payPrestoreAccountMapper.queryPayPrestoreAccountByOwnerId(payPrestore.getFeeUserId());
        //如果当前的业主没有账号 就创建一个新的金额为0的账号
        if (ObjectUtils.isEmpty(payPrestoreAccount)) {
            payPrestoreAccount=new PayPrestoreAccount();
            payPrestoreAccount.setAmt(new BigDecimal(0));
            payPrestoreAccount.setFeeUserId(payPrestore.getFeeUserId());
            payPrestoreAccount.setFeeUserName(payPrestore.getFeeUserName());
            payPrestoreAccount.setCreateTime(new Date());
            payPrestoreAccount.setCreateBy(SecurityUtils.getUsername());
            this.payPrestoreAccountMapper.insertPayPrestoreAccount(payPrestoreAccount);
        }
        return payPrestore;
    }

    /**
     * 费用预存确定
     *
     * @param id
     * @return
     */
    @Override
    public int confirmPay(Long id) {
        //根据ID查询记录信息
        PayPrestore payPrestore = this.payPrestoreMapper.selectPayPrestoreById(id);
        if (ObjectUtils.isEmpty(payPrestore)) {
            throw new ServiceException("当前单据不存在");
        }
        //状态必须是【订单创建】才能确认
        if (!payPrestore.getState().equals(PmsConstants.PAY_ORDER_STATE_0)) {
            throw new ServiceException("当前单据状态不是【订单创建】不能进行确认");
        }
        //根据业主ID查询业主的账号信息
        PayPrestoreAccount payPrestoreAccount = payPrestoreAccountMapper.queryPayPrestoreAccountByOwnerId(payPrestore.getFeeUserId());
        if (ObjectUtils.isEmpty(payPrestoreAccount)) {
            payPrestoreAccount=new PayPrestoreAccount();
            payPrestoreAccount.setAmt(payPrestore.getAmt());
            payPrestoreAccount.setFeeUserId(payPrestore.getFeeUserId());
            payPrestoreAccount.setFeeUserName(payPrestore.getFeeUserName());
            payPrestoreAccount.setCreateTime(new Date());
            payPrestoreAccount.setCreateBy(SecurityUtils.getUsername());
            this.payPrestoreAccountMapper.insertPayPrestoreAccount(payPrestoreAccount);
        }else{
            //更新账号金额
            payPrestoreAccount.setAmt(payPrestoreAccount.getAmt().add(payPrestore.getAmt()));
            payPrestoreAccount.setUpdateTime(new Date());
            payPrestoreAccount.setUpdateBy(SecurityUtils.getUsername());
            this.payPrestoreAccountMapper.updatePayPrestoreAccount(payPrestoreAccount);
        }
        //修改单据状态
        payPrestore.setState(PmsConstants.PAY_ORDER_STATE_2);
        return this.payPrestoreMapper.updatePayPrestore(payPrestore);
    }

    /**
     * 根据业主ID查询当前业主的所有预存款
     * @param id
     * @return
     */
    @Override
    public PayPrestoreAccount queryPayPrestoreAccountByUserOwnerId(Long id) {
        return this.payPrestoreAccountMapper.queryPayPrestoreAccountByOwnerId(id);
    }

    /**
     * 新增费用预存[退费]
     *
     * @param payPrestore
     * @return
     */
    @Override
    @Transactional
    public PayPrestore addRefund(PayPrestore payPrestore) {
        payPrestore.setType(PmsConstants.PAY_PRESTORE_TYPE_REFUND);//状态 pay refund
        payPrestore.setState(PmsConstants.PAY_ORDER_STATE_0);//订单创建
        payPrestore.setCreateTime(DateUtils.getNowDate());
        payPrestore.setCreateBy(SecurityUtils.getUsername());
        //处理前缀
        String perfix = sysConfigService.selectConfigByKey(PmsConstants.PREFIX_REFUND_STORE_TF);
        if (!StringUtils.hasText(perfix)) {
            throw new ServiceException(PmsConstants.PREFIX_PAY_STORE_YC + "单号前缀ID没有配置");
        }
        payPrestore.setOrderNo(perfix + IdUtil.getSnowflakeNextIdStr());
        //根据业主ID查询账号对象
        PayPrestoreAccount payPrestoreAccount = this.payPrestoreAccountMapper.queryPayPrestoreAccountByOwnerId(payPrestore.getFeeUserId());
        if (ObjectUtils.isEmpty(payPrestoreAccount)) {
            throw new ServiceException("业主账号不存在");
        }
        BigDecimal finalMoney=payPrestoreAccount.getAmt().subtract(payPrestore.getAmt());
        if(finalMoney.doubleValue()<0){
            throw new ServiceException("业主账号金额不足");
        }
        payPrestoreAccount.setAmt(finalMoney);
        int row = this.payPrestoreMapper.insertPayPrestore(payPrestore);
        if(row<=0){
            throw new ServiceException("操作失败");
        }
        return payPrestore;
    }

    /**
     * 费用退还确定
     *
     * @param id
     * @return
     */
    @Override
    public int confirmRefund(Long id) {
        //根据ID查询记录信息
        PayPrestore payPrestore = this.payPrestoreMapper.selectPayPrestoreById(id);
        if (ObjectUtils.isEmpty(payPrestore)) {
            throw new ServiceException("当前单据不存在");
        }
        //状态必须是【订单创建】才能确认
        if (!payPrestore.getState().equals(PmsConstants.PAY_ORDER_STATE_0)) {
            throw new ServiceException("当前单据状态不是【订单创建】不能进行确认");
        }
        //根据业主ID查询账号对象
        PayPrestoreAccount payPrestoreAccount = this.payPrestoreAccountMapper.queryPayPrestoreAccountByOwnerId(payPrestore.getFeeUserId());
        if (ObjectUtils.isEmpty(payPrestoreAccount)) {
            throw new ServiceException("业主账号不存在");
        }
        BigDecimal finalMoney=payPrestoreAccount.getAmt().subtract(payPrestore.getAmt());
        if(finalMoney.doubleValue()<0){
            throw new ServiceException("业主账号金额不足");
        }
        payPrestoreAccount.setAmt(finalMoney);
        this.payPrestoreAccountMapper.updatePayPrestoreAccount(payPrestoreAccount);
        //更新状态
        payPrestore.setState(PmsConstants.PAY_ORDER_STATE_5);
        return this.payPrestoreMapper.updatePayPrestore(payPrestore);
    }
}
