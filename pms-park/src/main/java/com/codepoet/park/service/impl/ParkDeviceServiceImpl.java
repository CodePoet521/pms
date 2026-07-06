package com.codepoet.park.service.impl;

import com.codepoet.common.utils.DateUtils;
import com.codepoet.park.domain.ParkDevice;
import com.codepoet.park.mapper.ParkDeviceMapper;
import com.codepoet.park.service.IParkDeviceService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 匝道设备管理Service业务层处理
 *
 * @author CodePoet
 * @date 2023-03-08
 */
@Service
public class ParkDeviceServiceImpl implements IParkDeviceService
{
    @Autowired
    private ParkDeviceMapper parkDeviceMapper;

    /**
     * 查询匝道设备管理
     *
     * @param id 匝道设备管理主键
     * @return 匝道设备管理
     */
    @Override
    public ParkDevice selectParkDeviceById(Long id)
    {
        return parkDeviceMapper.selectParkDeviceById(id);
    }

    /**
     * 查询匝道设备管理列表
     *
     * @param parkDevice 匝道设备管理
     * @return 匝道设备管理
     */
    @Override
    public List<ParkDevice> selectParkDeviceList(ParkDevice parkDevice)
    {
        return parkDeviceMapper.selectParkDeviceList(parkDevice);
    }

    /**
     * 新增匝道设备管理
     *
     * @param parkDevice 匝道设备管理
     * @return 结果
     */
    @Override
    public int insertParkDevice(ParkDevice parkDevice)
    {
        parkDevice.setCreateTime(DateUtils.getNowDate());
        return parkDeviceMapper.insertParkDevice(parkDevice);
    }

    /**
     * 修改匝道设备管理
     *
     * @param parkDevice 匝道设备管理
     * @return 结果
     */
    @Override
    public int updateParkDevice(ParkDevice parkDevice)
    {
        parkDevice.setUpdateTime(DateUtils.getNowDate());
        return parkDeviceMapper.updateParkDevice(parkDevice);
    }

    /**
     * 批量删除匝道设备管理
     *
     * @param ids 需要删除的匝道设备管理主键
     * @return 结果
     */
    @Override
    public int deleteParkDeviceByIds(Long[] ids)
    {
        return parkDeviceMapper.deleteParkDeviceByIds(ids);
    }

    /**
     * 删除匝道设备管理信息
     *
     * @param id 匝道设备管理主键
     * @return 结果
     */
    @Override
    public int deleteParkDeviceById(Long id)
    {
        return parkDeviceMapper.deleteParkDeviceById(id);
    }
}
