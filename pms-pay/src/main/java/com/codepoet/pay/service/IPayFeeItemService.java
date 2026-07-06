package com.codepoet.pay.service;

import com.codepoet.pay.domain.PayFeeItem;

import java.util.List;

/**
 * 收费项目管理Service接口
 * 
 * @author CodePoet
 * @date 2024-01-15
 */
public interface IPayFeeItemService 
{
    /**
     * 查询收费项目管理
     * 
     * @param id 收费项目管理主键
     * @return 收费项目管理
     */
    public PayFeeItem selectPayFeeItemById(Long id);

    /**
     * 查询收费项目管理列表
     * 
     * @param payFeeItem 收费项目管理
     * @return 收费项目管理集合
     */
    public List<PayFeeItem> selectPayFeeItemList(PayFeeItem payFeeItem);

    /**
     * 新增收费项目管理
     * 
     * @param payFeeItem 收费项目管理
     * @return 结果
     */
    public int insertPayFeeItem(PayFeeItem payFeeItem);

    /**
     * 修改收费项目管理
     * 
     * @param payFeeItem 收费项目管理
     * @return 结果
     */
    public int updatePayFeeItem(PayFeeItem payFeeItem);

    /**
     * 批量删除收费项目管理
     * 
     * @param ids 需要删除的收费项目管理主键集合
     * @return 结果
     */
    public int deletePayFeeItemByIds(Long[] ids);

    /**
     * 删除收费项目管理信息
     * 
     * @param id 收费项目管理主键
     * @return 结果
     */
    public int deletePayFeeItemById(Long id);

    /**
     * 根据出租出售类型查询默认配置项
     * @param type
     * @return
     */
    List<PayFeeItem> queryDefaultPayFeeItemByType(String type);

    /**
     * 保存默认收费项目
     * @param type
     * @param ids
     * @return
     */
    int addDefaultPayItemConfig(String type, Long[] ids);

    /**
     * 根据配置项目ID和类型删除默认收费项目
     * @param id
     * @param type
     * @return
     */
    int delDefaultPayFeeItem(Long id, String type);
}
