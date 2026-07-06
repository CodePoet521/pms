package com.codepoet.pay.service.impl;

import cn.hutool.core.date.DateUtil;
import cn.hutool.core.lang.Assert;
import cn.hutool.core.util.IdUtil;
import com.codepoet.asset.domain.AssetHouse;
import com.codepoet.asset.mapper.AssetHouseMapper;
import com.codepoet.common.constant.PmsConstants;
import com.codepoet.common.utils.SecurityUtils;
import com.codepoet.pay.domain.PayContract;
import com.codepoet.pay.domain.PayContractFee;
import com.codepoet.pay.domain.PayFeeItem;
import com.codepoet.pay.domain.PayOrder;
import com.codepoet.pay.mapper.PayContractFeeMapper;
import com.codepoet.pay.mapper.PayContractMapper;
import com.codepoet.pay.mapper.PayFeeItemMapper;
import com.codepoet.pay.mapper.PayOrderMapper;
import com.codepoet.pay.service.IPayOrderService;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import javax.annotation.Resource;
import java.math.BigDecimal;
import java.util.Arrays;
import java.util.Date;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

/**
 * 订单项目Service业务层处理
 * 
 * @author CodePoet
 * @date 2024-01-18
 */
@Service
public class PayOrderServiceImpl implements IPayOrderService 
{
    @Resource
    private PayOrderMapper payOrderMapper;

    @Resource
    private PayContractMapper payContractMapper;

    @Resource
    private PayContractFeeMapper payContractFeeMapper;

    @Resource
    private PayFeeItemMapper payFeeItemMapper;

    @Resource
    private AssetHouseMapper assetHouseMapper;


    /**
     * 查询订单项目列表
     * 
     * @param payOrder 订单项目
     * @return 订单项目
     */
    @Override
    public List<PayOrder> selectPayOrderList(PayOrder payOrder)
    {
        return payOrderMapper.selectPayOrderList(payOrder);
    }

    /**
     * 添加收费项目创建订单
     * 1.根据合同ID查询合同数据
     * 2.根据合同ID+收费项目ID查询合同的收费项目
     * 3.根据收费项目ID拿到所有收费项目(取里面的价格和类型，算金额)
     * 4.从合同里面拿到houseId取出house的数据
     *
     * @param contractId
     * @param ids
     * @return
     */
    @Override
    @Transactional
    public int addOrderNormal(Long contractId, Long[] ids) {
        //把ids转成List<Long>
        List<Long> feeItemIds= Arrays.asList(ids);
//        List<Long> collect = Arrays.stream(ids).collect(Collectors.toList());
        //根据合同ID查询合同数据
        PayContract payContract = this.payContractMapper.selectPayContractById(contractId);
        Assert.notNull(payContract,"合同不存在");
        //取出houseId
        Long houseId = payContract.getHouseId();
        //根据houseId取出商铺数据
        AssetHouse assetHouse = this.assetHouseMapper.selectAssetHouseById(houseId);
        Assert.notNull(assetHouse,"合同对应的商铺数据不存在");
        //根据收费项目ID取出所有的收费项目
        List<PayFeeItem> payFeeItems = payFeeItemMapper.selectPayFeeItemByIds(feeItemIds);
        //把payFeeItems转成Map<ItemId,PayFeeItem>
        Map<Long,PayFeeItem> payFeeItemMap=payFeeItems.stream().collect(Collectors.toMap(PayFeeItem::getId,payFeeItem -> payFeeItem));
        //根据合同ID和收费项目ID查询合同的收费项数据
        List<PayContractFee> payContractFees=this.payContractFeeMapper.queryContractFeeItemByContractIdAndFeeItemIds(contractId, ids);
        payContractFees.forEach(payContractFee -> {
            PayFeeItem payFeeItem = payFeeItemMap.get(payContractFee.getFeeItemId());
            PayOrder payOrder=new PayOrder();
            payOrder.setOrderId(IdUtil.getSnowflakeNextIdStr());
            String username = SecurityUtils.getUsername();
            Date time = new Date();
            payOrder.setCreateBy(username);
            payOrder.setUpdateBy(username);
            payOrder.setCreateTime(time);
            payOrder.setUpdateTime(time);
            payOrder.setHouseId(houseId);
            payOrder.setContractId(contractId);
            payOrder.setPayState(PmsConstants.PAY_ORDER_STATE_0);//创建
            payOrder.setItemName(payFeeItem.getName());
            Date nextBillDate = payContractFee.getNextBillDate();
            payOrder.setBeginTime(nextBillDate);
            //算结束时间
            Date endTime= DateUtil.offsetMonth(nextBillDate,payFeeItem.getPeriod());
            payOrder.setEndTime(endTime);
            //更新payContractFee的下次收费时间
            payContractFee.setNextBillDate(endTime);
            payContractFee.setTimes(payContractFee.getTimes()+1);
            this.payContractFeeMapper.updatePayContractFee(payContractFee);//把合同收费项目下次收费时间后推了
            payOrder.setNum(payFeeItem.getPeriod().longValue());
            //总价格
            cltAmt(payContract, assetHouse, payFeeItem, payOrder);
            //保存
            this.payOrderMapper.insertPayOrder(payOrder);
        });
        return 1;
    }



    /**
     * 计算费用
     * @param payContract
     * @param assetHouse
     * @param payFeeItem
     * @param payOrder
     */
    private void cltAmt(PayContract payContract, AssetHouse assetHouse, PayFeeItem payFeeItem, PayOrder payOrder) {
        String numType = payFeeItem.getNumType();
        switch (numType){
            case PmsConstants.FEE_ITEM_NUM_TYPE_FLAT://按户数收费
                payOrder.setPrice(payFeeItem.getPrice());
                payOrder.setAmt(payFeeItem.getPrice().multiply(new BigDecimal(payFeeItem.getPeriod())));
                break;
            case PmsConstants.FEE_ITEM_NUM_TYPE_PEOPLE://按人口数收费
                break;
            case PmsConstants.FEE_ITEM_NUM_TYPE_FLOOR://按楼层收费
                break;
            case PmsConstants.FEE_ITEM_NUM_TYPE_BUILDING_AREA://按占地面积收费
                payOrder.setPrice(payFeeItem.getPrice());
                payOrder.setAmt(payFeeItem.getPrice().multiply(new BigDecimal(payFeeItem.getPeriod())).multiply(assetHouse.getBuildingSquare()));
                break;
            case PmsConstants.FEE_ITEM_NUM_TYPE_USE_AREA://按使用面积收费
                payOrder.setPrice(payFeeItem.getPrice());
                payOrder.setAmt(payFeeItem.getPrice().multiply(new BigDecimal(payFeeItem.getPeriod())).multiply(assetHouse.getUseSquare()));
                break;
            case PmsConstants.FEE_ITEM_NUM_TYPE_METER://按走表数量
                break;
            case PmsConstants.FEE_ITEM_NUM_TYPE_RENT_FEE://按租金收费
                payOrder.setPrice(payContract.getRentFee());
                payOrder.setAmt(payContract.getRentFee().multiply(new BigDecimal(payFeeItem.getPeriod())));
                break;
        }
    }

    /**
     * 根据合同ID查询收费项目
     * 只查状态为0的
     *
     * @param id
     * @return
     */
    @Override
    public List<PayOrder> queryPayOrderByContractId(Long id) {
        return this.payOrderMapper.queryPayOrderByContractIdAndState(id,PmsConstants.PAY_ORDER_STATE_0);
    }
}
