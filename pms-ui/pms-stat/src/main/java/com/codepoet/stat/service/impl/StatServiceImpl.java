package com.codepoet.stat.service.impl;

import com.codepoet.stat.mapper.StatMapper;
import com.codepoet.stat.service.IStatService;
import com.codepoet.stat.vo.BasePieVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 描述 []
 * 作者 CodePoet
 */
@Service
public class StatServiceImpl implements IStatService {


    @Autowired
    private StatMapper statMapper;

    /**
     * 查询工作台的商铺租售比例数据
     *
     * @return
     */
    @Override
    public List<BasePieVO> statHouseState() {
        return this.statMapper.queryHouseState();
    }
}
