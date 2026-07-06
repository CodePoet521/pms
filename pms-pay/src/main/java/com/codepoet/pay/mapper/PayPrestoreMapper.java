package com.codepoet.pay.mapper;

import com.codepoet.pay.domain.PayPrestore;

import java.util.List;

/**
 * 预存Mapper接口
 * 
 * @author CodePoet
 * @date 2024-01-15
 */
public interface PayPrestoreMapper 
{
    /**
     * 查询预存
     * 
     * @param id 预存主键
     * @return 预存
     */
    public PayPrestore selectPayPrestoreById(Long id);

    /**
     * 查询预存列表
     * 
     * @param payPrestore 预存
     * @return 预存集合
     */
    public List<PayPrestore> selectPayPrestoreList(PayPrestore payPrestore);

    /**
     * 新增预存
     * 
     * @param payPrestore 预存
     * @return 结果
     */
    public int insertPayPrestore(PayPrestore payPrestore);

    /**
     * 修改预存
     * 
     * @param payPrestore 预存
     * @return 结果
     */
    public int updatePayPrestore(PayPrestore payPrestore);

    /**
     * 删除预存
     * 
     * @param id 预存主键
     * @return 结果
     */
    public int deletePayPrestoreById(Long id);

    /**
     * 批量删除预存
     * 
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deletePayPrestoreByIds(Long[] ids);
}
