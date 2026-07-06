package com.codepoet.park.mapper;

import com.codepoet.park.domain.ParkChargingRules;

import java.util.List;

/**
 * 停车场计费规则Mapper接口
 *
 * @author CodePoet
 * @date 2023-03-08
 */
public interface ParkChargingRulesMapper
{
    /**
     * 查询停车场计费规则
     *
     * @param id 停车场计费规则主键
     * @return 停车场计费规则
     */
    public ParkChargingRules selectParkChargingRulesById(Long id);

    /**
     * 查询停车场计费规则列表
     *
     * @param parkChargingRules 停车场计费规则
     * @return 停车场计费规则集合
     */
    public List<ParkChargingRules> selectParkChargingRulesList(ParkChargingRules parkChargingRules);

    /**
     * 新增停车场计费规则
     *
     * @param parkChargingRules 停车场计费规则
     * @return 结果
     */
    public int insertParkChargingRules(ParkChargingRules parkChargingRules);

    /**
     * 修改停车场计费规则
     *
     * @param parkChargingRules 停车场计费规则
     * @return 结果
     */
    public int updateParkChargingRules(ParkChargingRules parkChargingRules);

    /**
     * 删除停车场计费规则
     *
     * @param id 停车场计费规则主键
     * @return 结果
     */
    public int deleteParkChargingRulesById(Long id);

    /**
     * 批量删除停车场计费规则
     *
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteParkChargingRulesByIds(Long[] ids);

    List<ParkChargingRules> getParkRules();

}
