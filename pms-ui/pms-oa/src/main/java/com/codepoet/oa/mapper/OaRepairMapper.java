package com.codepoet.oa.mapper;

import java.util.List;
import com.codepoet.oa.domain.OaRepair;

/**
 * 维修工单Mapper接口
 * 
 * @author CodePoet
 * @date 2023-11-03
 */
public interface OaRepairMapper 
{
    /**
     * 查询维修工单
     * 
     * @param id 维修工单主键
     * @return 维修工单
     */
    public OaRepair selectOaRepairById(Long id);

    /**
     * 查询维修工单列表
     * 
     * @param oaRepair 维修工单
     * @return 维修工单集合
     */
    public List<OaRepair> selectOaRepairList(OaRepair oaRepair);

    /**
     * 新增维修工单
     * 
     * @param oaRepair 维修工单
     * @return 结果
     */
    public int insertOaRepair(OaRepair oaRepair);

    /**
     * 修改维修工单
     * 
     * @param oaRepair 维修工单
     * @return 结果
     */
    public int updateOaRepair(OaRepair oaRepair);

    /**
     * 删除维修工单
     * 
     * @param id 维修工单主键
     * @return 结果
     */
    public int deleteOaRepairById(Long id);

    /**
     * 批量删除维修工单
     * 
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteOaRepairByIds(Long[] ids);
}
