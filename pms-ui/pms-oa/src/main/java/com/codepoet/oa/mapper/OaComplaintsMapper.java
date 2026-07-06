package com.codepoet.oa.mapper;

import java.util.List;
import com.codepoet.oa.domain.OaComplaints;

/**
 * 投诉工单Mapper接口
 * 
 * @author CodePoet
 * @date 2023-11-03
 */
public interface OaComplaintsMapper 
{
    /**
     * 查询投诉工单
     * 
     * @param id 投诉工单主键
     * @return 投诉工单
     */
    public OaComplaints selectOaComplaintsById(Long id);

    /**
     * 查询投诉工单列表
     * 
     * @param oaComplaints 投诉工单
     * @return 投诉工单集合
     */
    public List<OaComplaints> selectOaComplaintsList(OaComplaints oaComplaints);

    /**
     * 新增投诉工单
     * 
     * @param oaComplaints 投诉工单
     * @return 结果
     */
    public int insertOaComplaints(OaComplaints oaComplaints);

    /**
     * 修改投诉工单
     * 
     * @param oaComplaints 投诉工单
     * @return 结果
     */
    public int updateOaComplaints(OaComplaints oaComplaints);

    /**
     * 删除投诉工单
     * 
     * @param id 投诉工单主键
     * @return 结果
     */
    public int deleteOaComplaintsById(Long id);

    /**
     * 批量删除投诉工单
     * 
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteOaComplaintsByIds(Long[] ids);
}
