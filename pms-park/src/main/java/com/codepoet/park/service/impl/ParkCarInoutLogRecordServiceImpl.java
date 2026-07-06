package com.codepoet.park.service.impl;

import com.codepoet.common.utils.DateUtils;
import com.codepoet.park.domain.ParkCarInoutLogRecord;
import com.codepoet.park.mapper.ParkCarInoutLogRecordMapper;
import com.codepoet.park.service.IParkCarInoutLogRecordService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 车辆通行记录Service业务层处理
 *
 * @author CodePoet
 * @date 2023-03-10
 */
@Service
public class ParkCarInoutLogRecordServiceImpl implements IParkCarInoutLogRecordService
{
    @Autowired
    private ParkCarInoutLogRecordMapper parkCarInoutLogRecordMapper;

    /**
     * 查询车辆通行记录
     *
     * @param id 车辆通行记录主键
     * @return 车辆通行记录
     */
    @Override
    public ParkCarInoutLogRecord selectParkCarInoutLogRecordById(Long id)
    {
        return parkCarInoutLogRecordMapper.selectParkCarInoutLogRecordById(id);
    }

    /**
     * 查询车辆通行记录列表
     *
     * @param parkCarInoutLogRecord 车辆通行记录
     * @return 车辆通行记录
     */
    @Override
    public List<ParkCarInoutLogRecord> selectParkCarInoutLogRecordList(ParkCarInoutLogRecord parkCarInoutLogRecord)
    {
        return parkCarInoutLogRecordMapper.selectParkCarInoutLogRecordList(parkCarInoutLogRecord);
    }

    /**
     * 新增车辆通行记录
     *
     * @param parkCarInoutLogRecord 车辆通行记录
     * @return 结果
     */
    @Override
    public int insertParkCarInoutLogRecord(ParkCarInoutLogRecord parkCarInoutLogRecord)
    {
        parkCarInoutLogRecord.setCreateTime(DateUtils.getNowDate());
        return parkCarInoutLogRecordMapper.insertParkCarInoutLogRecord(parkCarInoutLogRecord);
    }

    /**
     * 修改车辆通行记录
     *
     * @param parkCarInoutLogRecord 车辆通行记录
     * @return 结果
     */
    @Override
    public int updateParkCarInoutLogRecord(ParkCarInoutLogRecord parkCarInoutLogRecord)
    {
        parkCarInoutLogRecord.setUpdateTime(DateUtils.getNowDate());
        return parkCarInoutLogRecordMapper.updateParkCarInoutLogRecord(parkCarInoutLogRecord);
    }

    /**
     * 批量删除车辆通行记录
     *
     * @param ids 需要删除的车辆通行记录主键
     * @return 结果
     */
    @Override
    public int deleteParkCarInoutLogRecordByIds(Long[] ids)
    {
        return parkCarInoutLogRecordMapper.deleteParkCarInoutLogRecordByIds(ids);
    }

    /**
     * 删除车辆通行记录信息
     *
     * @param id 车辆通行记录主键
     * @return 结果
     */
    @Override
    public int deleteParkCarInoutLogRecordById(Long id)
    {
        return parkCarInoutLogRecordMapper.deleteParkCarInoutLogRecordById(id);
    }
}
