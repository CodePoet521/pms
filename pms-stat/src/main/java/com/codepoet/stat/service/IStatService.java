package com.codepoet.stat.service;

import com.codepoet.stat.vo.BasePieVO;

import java.util.List;

/**
 * 描述 []
 * 作者 CodePoet
 */
public interface IStatService {
    /**
     * 查询工作台的商铺租售比例数据
     * @return
     */
    List<BasePieVO> statHouseState();
}
