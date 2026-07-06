package com.codepoet.park.service;

import com.codepoet.park.domain.ParkCarInoutLogRecord;

import java.util.List;

/**
 * 车辆通行记录Service接口
 *
 * @author CodePoet
 * @date 2023-03-10
 */
public interface IParkCarInoutLogRecordService
{
    /**
     * 查询车辆通行记录
     *
     * @param id 车辆通行记录主键
     * @return 车辆通行记录
     */
    public ParkCarInoutLogRecord selectParkCarInoutLogRecordById(Long id);

    /**
     * 查询车辆通行记录列表
     *
     * @param parkCarInoutLogRecord 车辆通行记录
     * @return 车辆通行记录集合
     */
    public List<ParkCarInoutLogRecord> selectParkCarInoutLogRecordList(ParkCarInoutLogRecord parkCarInoutLogRecord);

    /**
     * 新增车辆通行记录
     *
     * @param parkCarInoutLogRecord 车辆通行记录
     * @return 结果
     */
    public int insertParkCarInoutLogRecord(ParkCarInoutLogRecord parkCarInoutLogRecord);

    /**
     * 修改车辆通行记录
     *
     * @param parkCarInoutLogRecord 车辆通行记录
     * @return 结果
     */
    public int updateParkCarInoutLogRecord(ParkCarInoutLogRecord parkCarInoutLogRecord);

    /**
     * 批量删除车辆通行记录
     *
     * @param ids 需要删除的车辆通行记录主键集合
     * @return 结果
     */
    public int deleteParkCarInoutLogRecordByIds(Long[] ids);

    /**
     * 删除车辆通行记录信息
     *
     * @param id 车辆通行记录主键
     * @return 结果
     */
    public int deleteParkCarInoutLogRecordById(Long id);
}
