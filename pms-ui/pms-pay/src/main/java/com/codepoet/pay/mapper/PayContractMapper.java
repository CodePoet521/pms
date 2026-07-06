package com.codepoet.pay.mapper;

import com.codepoet.pay.domain.PayContract;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 出租出售合同Mapper接口
 * 
 * @author CodePoet
 * @date 2024-01-16
 */
public interface PayContractMapper 
{
    /**
     * 查询出租出售合同
     * 
     * @param id 出租出售合同主键
     * @return 出租出售合同
     */
    public PayContract selectPayContractById(Long id);

    /**
     * 查询出租出售合同列表
     * 
     * @param payContract 出租出售合同
     * @return 出租出售合同集合
     */
    public List<PayContract> selectPayContractList(PayContract payContract);

    /**
     * 新增出租出售合同
     * 
     * @param payContract 出租出售合同
     * @return 结果
     */
    public int insertPayContract(PayContract payContract);

    /**
     * 修改出租出售合同
     * 
     * @param payContract 出租出售合同
     * @return 结果
     */
    public int updatePayContract(PayContract payContract);

    /**
     * 删除出租出售合同
     * 
     * @param id 出租出售合同主键
     * @return 结果
     */
    public int deletePayContractById(Long id);

    /**
     * 批量删除出租出售合同
     * 
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deletePayContractByIds(Long[] ids);

    /**
     * 根据houseId和正常的状态查询一个合同数据
     * @param houseId
     * @param state
     * @return
     */
    PayContract queryContractByHouseIdAndState(@Param("houseId") Long houseId, @Param("state") String state);
}
