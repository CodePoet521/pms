package com.codepoet.park.service;

import com.codepoet.park.domain.ParkDevice;

import java.util.List;

/**
 * 匝道设备管理Service接口
 *
 * @author CodePoet
 * @date 2023-03-08
 */
public interface IParkDeviceService
{
    /**
     * 查询匝道设备管理
     *
     * @param id 匝道设备管理主键
     * @return 匝道设备管理
     */
    public ParkDevice selectParkDeviceById(Long id);

    /**
     * 查询匝道设备管理列表
     *
     * @param parkDevice 匝道设备管理
     * @return 匝道设备管理集合
     */
    public List<ParkDevice> selectParkDeviceList(ParkDevice parkDevice);

    /**
     * 新增匝道设备管理
     *
     * @param parkDevice 匝道设备管理
     * @return 结果
     */
    public int insertParkDevice(ParkDevice parkDevice);

    /**
     * 修改匝道设备管理
     *
     * @param parkDevice 匝道设备管理
     * @return 结果
     */
    public int updateParkDevice(ParkDevice parkDevice);

    /**
     * 批量删除匝道设备管理
     *
     * @param ids 需要删除的匝道设备管理主键集合
     * @return 结果
     */
    public int deleteParkDeviceByIds(Long[] ids);

    /**
     * 删除匝道设备管理信息
     *
     * @param id 匝道设备管理主键
     * @return 结果
     */
    public int deleteParkDeviceById(Long id);
}
