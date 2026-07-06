package com.codepoet.pay.service.impl;

import cn.hutool.core.lang.Assert;
import cn.hutool.core.util.IdUtil;
import com.codepoet.asset.domain.AssetHouse;
import com.codepoet.asset.mapper.AssetHouseMapper;
import com.codepoet.common.constant.HttpStatus;
import com.codepoet.common.constant.PmsConstants;
import com.codepoet.common.exception.ServiceException;
import com.codepoet.common.utils.SecurityUtils;
import com.codepoet.pay.domain.*;
import com.codepoet.pay.dto.PayTradeOrderDTO;
import com.codepoet.pay.mapper.*;
import com.codepoet.pay.pay.PayService;
import com.codepoet.pay.service.IPayTradeOrderService;
import com.codepoet.system.service.ISysConfigService;
import lombok.extern.log4j.Log4j2;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import javax.annotation.Resource;
import java.math.BigDecimal;
import java.util.Date;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

/**
 * 支付订单Service业务层处理
 * 
 * @author CodePoet
 * @date 2024-01-19
 */
@Service
@Log4j2
public class PayTradeOrderServiceImpl implements IPayTradeOrderService 
{
    @Resource
    private PayTradeOrderMapper payTradeOrderMapper;

    @Resource
    private PayTradeOrderItemMapper payTradeOrderItemMapper;

    @Resource
    private AssetHouseMapper assetHouseMapper;

    @Resource
    private PayOrderMapper payOrderMapper;

    @Resource
    private PayPrestoreMapper payPrestoreMapper;

    @Resource
    private PayPrestoreAccountMapper payPrestoreAccountMapper;

    @Resource
    private ISysConfigService sysConfigService;

    @Resource
    private PayService payService;

    /**
     * 收银台--保存订单
     * pay_trade_order  订单表
     * pay_trade_order_item  订单详情表  【里面的数据是pay_order的子集】
     * pay_order  收费项目的候选表
     * pay_prestore  预存记录表，。处理代扣
     * pay_prestore_account  业主的预存账户表
     *
     * @param payTradeOrderDTO
     * @return
     */
    @Override
    @Transactional
    public int addPayTradeOrder(PayTradeOrderDTO payTradeOrderDTO) {
        Long houseId = payTradeOrderDTO.getHouseId(); //商铺ID
        Long ownerId = payTradeOrderDTO.getOwnerId();//业主ID
        String ownerName = payTradeOrderDTO.getOwnerName();//业主姓名
        String payType = payTradeOrderDTO.getPayType();//支付类型
        BigDecimal receivableAmount = payTradeOrderDTO.getReceivableAmount();//实付金额
        BigDecimal withholdAmount = payTradeOrderDTO.getWithholdAmount();//代扣金额
        String yesNo = payTradeOrderDTO.getYesNo();//是否代扣
        //1.根据商铺ID获取商铺对象
        AssetHouse assetHouse = this.assetHouseMapper.selectAssetHouseById(houseId);
        Assert.notNull(assetHouse,"商铺不存在");
        //生成订单号
        String perfix = sysConfigService.selectConfigByKey(PmsConstants.PREFIX_ORDER_TRADE);
        Assert.notNull(perfix,"订单号前缀没有配置");
        String id=perfix+ IdUtil.getSnowflakeNextIdStr();
        //取出payOrders里面的所有id[前端给的金额数据尽量不要用]
        List<Long> ids = payTradeOrderDTO.getPayOrders().stream().map(PayOrder::getId).collect(Collectors.toList());
        //根据ids去pay_order表里面查询新的数据
        List<PayOrder> payOrderList=this.payOrderMapper.selectPayOrderListByIds(ids);
        //计算总金额
        BigDecimal totalAmount=new BigDecimal("0");
        StringBuilder subject=new StringBuilder("商铺["+assetHouse.getName()+"]的");
        StringBuilder body=new StringBuilder();
        for (PayOrder payOrder : payOrderList) {
            subject.append("["+payOrder.getItemName()+"]");
            totalAmount=totalAmount.add(payOrder.getAmt());
            body.append("|"+payOrder.getItemName()+"|");
        }
        subject.append("缴费订单");
        //判断是否选择了代扣
        if (yesNo.equals(PmsConstants.PAY_WITHHOLD_Y)) {
            //根据业主ID查询这个业主还有没有钱
            PayPrestoreAccount account = this.payPrestoreAccountMapper.queryPayPrestoreAccountByOwnerId(ownerId);
            Assert.notNull(account,"当前业主没有预存账号");
            Assert.isFalse(account.getAmt().doubleValue()<withholdAmount.doubleValue(),"业主预存账号金额不足");
//            if(account.getAmt().doubleValue()<withholdAmount.doubleValue()){
//                throw new ServiceException("业主预存账号金额不足");
//            }
            //账户余额足  减余额，加流水
            account.setAmt(account.getAmt().subtract(withholdAmount));
            //更新
            this.payPrestoreAccountMapper.updatePayPrestoreAccount(account);
            //记录流水pay_prestore
            PayPrestore prestore=new PayPrestore();
            String prefix = sysConfigService.selectConfigByKey(PmsConstants.PREFIX_PAY_STORE_YC);
            Assert.notNull(prefix,"预存的单号前缀没有配置");
            prestore.setOrderNo(prefix + IdUtil.getSnowflake().nextIdStr());
            prestore.setType(PmsConstants.PAY_PRESTORE_TYPE_WITHHOLD);
            prestore.setCreateTime(new Date());
            prestore.setCreateBy(SecurityUtils.getUsername());
            prestore.setState(PmsConstants.PAY_ORDER_STATE_2);
            prestore.setPayType(PmsConstants.PAY_TYPE_CASH);
            prestore.setFeeUserId(ownerId);
            prestore.setFeeUserName(ownerName);
            prestore.setAmt(withholdAmount);
            this.payPrestoreMapper.insertPayPrestore(prestore);
        }
        //装备PayTradeOrder的数据
        PayTradeOrder tradeOrder=new PayTradeOrder();
        tradeOrder.setId(id);
        tradeOrder.setOwnerId(ownerId);
        tradeOrder.setOwnerName(ownerName);
        tradeOrder.setTotalAmount(totalAmount);
        tradeOrder.setReceivableAmount(receivableAmount);
        tradeOrder.setWithholdAmount(withholdAmount);
        tradeOrder.setSubject(subject.toString());
        tradeOrder.setBody(body.toString());
        tradeOrder.setYesNo(yesNo);
        tradeOrder.setPayType(payType);
        tradeOrder.setState(PmsConstants.PAY_ORDER_STATE_0);//订单创建
        if(payType.equals(PmsConstants.PAY_TYPE_CASH)){//现金
            //直接支付成功
            tradeOrder.setState(PmsConstants.PAY_ORDER_STATE_2);
            tradeOrder.setSuccessTime(new Date());
        }
        tradeOrder.setCreateBy(SecurityUtils.getUsername());
        tradeOrder.setCreateTime(new Date());
        int row=this.payTradeOrderMapper.insertPayTradeOrder(tradeOrder);
        //保存订单详情
        for (PayOrder payOrder : payOrderList) {
            PayTradeOrderItem item=new PayTradeOrderItem();
            item.setOrderId(payOrder.getOrderId());
            item.setTradeId(id);
            item.setItemName(payOrder.getItemName());
            item.setPrice(payOrder.getPrice());
            item.setAmt(payOrder.getAmt());
            item.setNum(payOrder.getNum());
            this.payTradeOrderItemMapper.insertPayTradeOrderItem(item);
            //更新payOrder里面的数据
            payOrder.setPayState(PmsConstants.PAY_ORDER_STATE_2);
            if(payType.equals(PmsConstants.PAY_TYPE_CASH)){//现金
                payOrder.setPayTime(new Date());
            }
            payOrder.setPayType(payType);
            this.payOrderMapper.updatePayOrder(payOrder);
        }
        return row;
    }

    /**
     * 根据主订单ID查询订单详情
     *
     * @param id
     * @return
     */
    @Override
    public List<PayTradeOrderItem> queryTradeOrderItemByTradeId(String id) {
        return this.payTradeOrderItemMapper.queryTradeOrderItemByTradeId(id);
    }

    /**
     * @param outTradeNo
     * @param tradeNo
     */
    @Override
    @Transactional
    public void paySuccess(String outTradeNo, String tradeNo) {
        //更新订单状态和支付时间，和支付宝的订单号
        PayTradeOrder payTradeOrder = this.payTradeOrderMapper.selectPayTradeOrderById(outTradeNo);
        Assert.notNull(payTradeOrder,"订单号不存在");
        if (payTradeOrder.getState().equals(PmsConstants.PAY_ORDER_STATE_0)) {
            //判断是不是真的支付成功
            Map<String, Object> map = payService.queryPayByOutTradeNo(outTradeNo);
            if (!map.get("code").equals(HttpStatus.SUCCESS)) {
                log.error("检查到订单没有支付，是恶意回调，记录IP");
                throw new ServiceException("检查到订单没有支付，是恶意回调");
            }
            String tradeStatus = map.get("tradeStatus").toString();
            if (!tradeStatus.equals("TRADE_SUCCESS")) {
                log.error("检查到订单没有支付");
                throw new ServiceException("检查到订单没有支付");
            }
            payTradeOrder.setState(PmsConstants.PAY_ORDER_STATE_2);//支付成功
            payTradeOrder.setSuccessTime(new Date());
            payTradeOrder.setTradeNo(tradeNo);
            //更新
            this.payTradeOrderMapper.updatePayTradeOrder(payTradeOrder);
            //更新pay_order表里面的状态
            //根据订单号查询详情ID
            List<PayTradeOrderItem> orderItems = this.payTradeOrderItemMapper.queryTradeOrderItemByTradeId(tradeNo);
            List<String> orderIds = orderItems.stream().map(item -> item.getOrderId()).collect(Collectors.toList());
            this.payOrderMapper.updatePayOrderByOrderIds(orderIds,payTradeOrder.getPayType());
            return;
        }
        throw new ServiceException("订单状态不是订单创建状态");
    }

    /**
     * 查询支付订单
     * 
     * @param id 支付订单主键
     * @return 支付订单
     */
    @Override
    public PayTradeOrder selectPayTradeOrderById(String id)
    {
        return payTradeOrderMapper.selectPayTradeOrderById(id);
    }

    /**
     * 查询支付订单列表
     * 
     * @param payTradeOrder 支付订单
     * @return 支付订单
     */
    @Override
    public List<PayTradeOrder> selectPayTradeOrderList(PayTradeOrder payTradeOrder)
    {
        return payTradeOrderMapper.selectPayTradeOrderList(payTradeOrder);
    }


}
