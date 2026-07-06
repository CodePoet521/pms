package com.codepoet.park.mapper;

import com.codepoet.park.domain.ParkCar;

import java.util.List;

/**
 * 场内车辆Mapper接口
 *
 * @author CodePoet
 * @date 2023-03-09
 */
public interface ParkCarMapper
{
    /**
     * 查询场内车辆
     *
     * @param id 场内车辆主键
     * @return 场内车辆
     */
    public ParkCar selectParkCarById(Long id);

    /**
     * 查询场内车辆列表
     *
     * @param parkCar 场内车辆
     * @return 场内车辆集合
     */
    public List<ParkCar> selectParkCarList(ParkCar parkCar);

    /**
     * 新增场内车辆
     *
     * @param parkCar 场内车辆
     * @return 结果
     */
    public int insertParkCar(ParkCar parkCar);

    /**
     * 修改场内车辆
     *
     * @param parkCar 场内车辆
     * @return 结果
     */
    public int updateParkCar(ParkCar parkCar);

    /**
     * 删除场内车辆
     *
     * @param id 场内车辆主键
     * @return 结果
     */
    public int deleteParkCarById(Long id);

    /**
     * 批量删除场内车辆
     *
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteParkCarByIds(Long[] ids);
}
