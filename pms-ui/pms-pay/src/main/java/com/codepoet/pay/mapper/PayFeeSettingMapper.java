package com.codepoet.pay.mapper;

import com.codepoet.pay.domain.PayFeeSetting;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 默认收费项Mapper接口
 * 
 * @author CodePoet
 * @date 2024-01-16
 */
public interface PayFeeSettingMapper 
{
    /**
     * 查询默认收费项
     * 
     * @param feeItemId 默认收费项主键
     * @return 默认收费项
     */
    public PayFeeSetting selectPayFeeSettingByFeeItemId(Long feeItemId);

    /**
     * 查询默认收费项列表
     * 
     * @param payFeeSetting 默认收费项
     * @return 默认收费项集合
     */
    public List<PayFeeSetting> selectPayFeeSettingList(PayFeeSetting payFeeSetting);

    /**
     * 新增默认收费项
     * 
     * @param payFeeSetting 默认收费项
     * @return 结果
     */
    public int insertPayFeeSetting(PayFeeSetting payFeeSetting);

    /**
     * 修改默认收费项
     * 
     * @param payFeeSetting 默认收费项
     * @return 结果
     */
    public int updatePayFeeSetting(PayFeeSetting payFeeSetting);

    /**
     * 删除默认收费项
     * 
     * @param feeItemId 默认收费项主键
     * @return 结果
     */
    public int deletePayFeeSettingByFeeItemId(Long feeItemId);

    /**
     * 批量删除默认收费项
     * 
     * @param feeItemIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deletePayFeeSettingByFeeItemIds(Long[] feeItemIds);

    /**
     * 根据类型查询收费的ID
     * @param type
     * @return
     */
    List<Long> queryDefaultPayFeeItemByType(@Param("type") String type);

    /**
     * 根据类型删除
     * @param type
     */
    void deletePayFeeSettingByType(@Param("type") String type);

    /**
     * 根据配置项目ID和类型删除默认收费项目
     * @param id
     * @param type
     * @return
     */
    int delDefaultPayFeeItem(@Param("id") Long id, @Param("type") String type);
}
