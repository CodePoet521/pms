package com.codepoet.park.service.impl;

import com.codepoet.common.utils.DateUtils;
import com.codepoet.park.domain.ParkChargingRules;
import com.codepoet.park.mapper.ParkChargingRulesMapper;
import com.codepoet.park.service.IParkChargingRulesService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 停车场计费规则Service业务层处理
 *
 * @author CodePoet
 * @date 2023-03-08
 */
@Service
public class ParkChargingRulesServiceImpl implements IParkChargingRulesService
{
    @Autowired
    private ParkChargingRulesMapper parkChargingRulesMapper;

    /**
     * 查询停车场计费规则
     *
     * @param id 停车场计费规则主键
     * @return 停车场计费规则
     */
    @Override
    public ParkChargingRules selectParkChargingRulesById(Long id)
    {
        return parkChargingRulesMapper.selectParkChargingRulesById(id);
    }

    /**
     * 查询停车场计费规则列表
     *
     * @param parkChargingRules 停车场计费规则
     * @return 停车场计费规则
     */
    @Override
    public List<ParkChargingRules> selectParkChargingRulesList(ParkChargingRules parkChargingRules)
    {
        return parkChargingRulesMapper.selectParkChargingRulesList(parkChargingRules);
    }

    /**
     * 新增停车场计费规则
     *
     * @param parkChargingRules 停车场计费规则
     * @return 结果
     */
    @Override
    public int insertParkChargingRules(ParkChargingRules parkChargingRules)
    {
        parkChargingRules.setCreateTime(DateUtils.getNowDate());
        return parkChargingRulesMapper.insertParkChargingRules(parkChargingRules);
    }

    /**
     * 修改停车场计费规则
     *
     * @param parkChargingRules 停车场计费规则
     * @return 结果
     */
    @Override
    public int updateParkChargingRules(ParkChargingRules parkChargingRules)
    {
        parkChargingRules.setUpdateTime(DateUtils.getNowDate());
        return parkChargingRulesMapper.updateParkChargingRules(parkChargingRules);
    }

    /**
     * 批量删除停车场计费规则
     *
     * @param ids 需要删除的停车场计费规则主键
     * @return 结果
     */
    @Override
    public int deleteParkChargingRulesByIds(Long[] ids)
    {
        return parkChargingRulesMapper.deleteParkChargingRulesByIds(ids);
    }

    /**
     * 删除停车场计费规则信息
     *
     * @param id 停车场计费规则主键
     * @return 结果
     */
    @Override
    public int deleteParkChargingRulesById(Long id)
    {
        return parkChargingRulesMapper.deleteParkChargingRulesById(id);
    }

    /**
     * 获取停车场规则
     * @return
     */
    @Override
    public List<ParkChargingRules> getParkRules() {
        return this.parkChargingRulesMapper.getParkRules();
    }
}
