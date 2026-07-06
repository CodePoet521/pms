package com.codepoet.stat.controller;

import com.codepoet.common.core.domain.AjaxResult;
import com.codepoet.stat.service.IStatService;
import com.codepoet.stat.vo.BasePieVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

/**
 * 描述 []
 * 作者 CodePoet
 */
@RestController
@RequestMapping("stat/")
public class StatController {

    @Autowired
    private IStatService statService;

    /**
     * 查询工作台的商铺租售比例数据
     * @return
     */
    @GetMapping("dashboard/statHouseState")
    public AjaxResult statHouseState(){
        List<BasePieVO> basePieVOList=this.statService.statHouseState();
        return AjaxResult.success(basePieVOList);
    }



}
