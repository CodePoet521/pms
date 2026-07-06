package com.codepoet.park.service.impl;

import com.codepoet.common.utils.DateUtils;
import com.codepoet.park.domain.Park;
import com.codepoet.park.mapper.ParkMapper;
import com.codepoet.park.service.IParkService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 停车场Service业务层处理
 *
 * @author CodePoet
 * @date 2023-03-08
 */
@Service
public class ParkServiceImpl implements IParkService
{
    @Autowired
    private ParkMapper parkMapper;

    /**
     * 查询停车场
     *
     * @param id 停车场主键
     * @return 停车场
     */
    @Override
    public Park selectParkById(Long id)
    {
        return parkMapper.selectParkById(id);
    }

    /**
     * 查询停车场列表
     *
     * @param park 停车场
     * @return 停车场
     */
    @Override
    public List<Park> selectParkList(Park park)
    {
        return parkMapper.selectParkList(park);
    }

    /**
     * 新增停车场
     *
     * @param park 停车场
     * @return 结果
     */
    @Override
    public int insertPark(Park park)
    {
        park.setCreateTime(DateUtils.getNowDate());
        return parkMapper.insertPark(park);
    }

    /**
     * 修改停车场
     *
     * @param park 停车场
     * @return 结果
     */
    @Override
    public int updatePark(Park park)
    {
        park.setUpdateTime(DateUtils.getNowDate());
        return parkMapper.updatePark(park);
    }

    /**
     * 批量删除停车场
     *
     * @param ids 需要删除的停车场主键
     * @return 结果
     */
    @Override
    public int deleteParkByIds(Long[] ids)
    {
        return parkMapper.deleteParkByIds(ids);
    }

    /**
     * 删除停车场信息
     *
     * @param id 停车场主键
     * @return 结果
     */
    @Override
    public int deleteParkById(Long id)
    {
        return parkMapper.deleteParkById(id);
    }

    /**
     * 查询所有停车场
     * @return
     */
    @Override
    public List<Park> getAllParkingLoat() {
        return this.parkMapper.getAllParkingLoat();
    }
}
