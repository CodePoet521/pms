package com.codepoet.pay.service;

import com.codepoet.pay.domain.PayContract;
import com.codepoet.pay.domain.PayContractFee;
import com.codepoet.pay.domain.PayFeeItem;
import com.codepoet.pay.dto.PayContractAddDTO;

import java.util.List;

/**
 * 出租出售合同Service接口
 * 
 * @author CodePoet
 * @date 2024-01-16
 */
public interface IPayContractService 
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
     * @param payContractAddDTO 出租出售合同
     * @return 结果
     */
    public int insertPayContract(PayContractAddDTO payContractAddDTO);

    /**
     * 根据商铺ID查询当前商品的所有合同信息
     * @param houseId
     * @return
     */
    List<PayContract> queryContractsByHouseId(Long houseId);

    /**
     * 根据合同ID撤销合同
     * @param id
     * @return
     */
    int cancelContract(Long id);

    /**
     * 根据商铺ID和其它条件查询合同列表
     * @param id
     * @return
     */
    List<PayContractFee> listContractFeeItemByContractId(Long id);

    /**
     * 根据合同ID查询当前合同待收费的项目
     * @param contractId
     * @return
     */
    List<PayFeeItem> getContractFeeItemsByContractId(Long contractId);


    /**
     * 根据houseId和正常的状态查询一个合同数据
     * @param houseId
     * @param state 合同状态
     * @return
     */
    PayContract queryContractByHouseIdAndState(Long houseId, String state);
}
