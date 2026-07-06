package com.codepoet.pay.service.impl;

import com.codepoet.common.utils.DateUtils;
import com.codepoet.pay.domain.PayFeeItem;
import com.codepoet.pay.domain.PayFeeSetting;
import com.codepoet.pay.mapper.PayFeeItemMapper;
import com.codepoet.pay.mapper.PayFeeSettingMapper;
import com.codepoet.pay.service.IPayFeeItemService;
import org.apache.commons.collections4.CollectionUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.util.ObjectUtils;

import java.util.ArrayList;
import java.util.List;

/**
 * 收费项目管理Service业务层处理
 * 
 * @author CodePoet
 * @date 2024-01-15
 */
@Service
public class PayFeeItemServiceImpl implements IPayFeeItemService 
{
    @Autowired
    private PayFeeItemMapper payFeeItemMapper;

    @Autowired
    private PayFeeSettingMapper payFeeSettingMapper;

    /**
     * 查询收费项目管理
     * 
     * @param id 收费项目管理主键
     * @return 收费项目管理
     */
    @Override
    public PayFeeItem selectPayFeeItemById(Long id)
    {
        return payFeeItemMapper.selectPayFeeItemById(id);
    }

    /**
     * 查询收费项目管理列表
     * 
     * @param payFeeItem 收费项目管理
     * @return 收费项目管理
     */
    @Override
    public List<PayFeeItem> selectPayFeeItemList(PayFeeItem payFeeItem)
    {
        return payFeeItemMapper.selectPayFeeItemList(payFeeItem);
    }

    /**
     * 新增收费项目管理
     * 
     * @param payFeeItem 收费项目管理
     * @return 结果
     */
    @Override
    public int insertPayFeeItem(PayFeeItem payFeeItem)
    {
        payFeeItem.setCreateTime(DateUtils.getNowDate());
        return payFeeItemMapper.insertPayFeeItem(payFeeItem);
    }

    /**
     * 修改收费项目管理
     * 
     * @param payFeeItem 收费项目管理
     * @return 结果
     */
    @Override
    public int updatePayFeeItem(PayFeeItem payFeeItem)
    {
        payFeeItem.setUpdateTime(DateUtils.getNowDate());
        return payFeeItemMapper.updatePayFeeItem(payFeeItem);
    }

    /**
     * 批量删除收费项目管理
     * 
     * @param ids 需要删除的收费项目管理主键
     * @return 结果
     */
    @Override
    public int deletePayFeeItemByIds(Long[] ids)
    {
        return payFeeItemMapper.deletePayFeeItemByIds(ids);
    }

    /**
     * 删除收费项目管理信息
     * 
     * @param id 收费项目管理主键
     * @return 结果
     */
    @Override
    public int deletePayFeeItemById(Long id)
    {
        return payFeeItemMapper.deletePayFeeItemById(id);
    }

    /**
     * 根据出租出售类型查询默认配置项
     *
     * @param type
     * @return
     */
    @Override
    public List<PayFeeItem> queryDefaultPayFeeItemByType(String type) {
        //根据类型查询收费的ID
        List<Long> ids = this.payFeeSettingMapper.queryDefaultPayFeeItemByType(type);
        if (CollectionUtils.isEmpty(ids)) {
            return new ArrayList<>(0);
        }
        //根据ids查询收费项目的数据
        return this.payFeeItemMapper.selectPayFeeItemByIds(ids);
    }

    /**
     * 保存默认收费项目
     *
     * @param type rented
     * @param ids  1,2,3
     * @return
     */
    @Override
    public int addDefaultPayItemConfig(String type, Long[] ids) {
        //根据类型删除
        this.payFeeSettingMapper.deletePayFeeSettingByType(type);
        //保存
        if (!ObjectUtils.isEmpty(ids)&&ids.length>0) {
            for (Long id : ids) {
                PayFeeSetting payFeeSetting = new PayFeeSetting();
                payFeeSetting.setFeeItemId(id);
                payFeeSetting.setType(type);
                this.payFeeSettingMapper.insertPayFeeSetting(payFeeSetting);
            }
        }
        return 1;
    }

    /**
     * 根据配置项目ID和类型删除默认收费项目
     *
     * @param id
     * @param type
     * @return
     */
    @Override
    public int delDefaultPayFeeItem(Long id, String type) {
        return this.payFeeSettingMapper.delDefaultPayFeeItem(id,type);
    }
}
