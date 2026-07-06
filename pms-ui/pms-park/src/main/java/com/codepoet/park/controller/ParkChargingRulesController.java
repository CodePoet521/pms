package com.codepoet.park.controller;

import com.codepoet.common.annotation.Log;
import com.codepoet.common.core.controller.BaseController;
import com.codepoet.common.core.domain.AjaxResult;
import com.codepoet.common.core.page.TableDataInfo;
import com.codepoet.common.enums.BusinessType;
import com.codepoet.common.utils.poi.ExcelUtil;
import com.codepoet.park.domain.ParkChargingRules;
import com.codepoet.park.service.IParkChargingRulesService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpServletResponse;
import java.util.List;

/**
 * 停车场计费规则Controller
 *
 * @author CodePoet
 * @date 2023-03-08
 */
@RestController
@RequestMapping("/park/park")
public class ParkChargingRulesController extends BaseController {
    @Autowired
    private IParkChargingRulesService parkChargingRulesService;

    /**
     * 查询停车场计费规则列表
     */
    @PreAuthorize("@ss.hasPermi('park:park:list')")
    @GetMapping("/list")
    public TableDataInfo list(ParkChargingRules parkChargingRules) {
        startPage();
        List<ParkChargingRules> list = parkChargingRulesService.selectParkChargingRulesList(parkChargingRules);
        return getDataTable(list);
    }

    /**
     * 导出停车场计费规则列表
     */
    @PreAuthorize("@ss.hasPermi('park:park:export')")
    @Log(title = "停车场计费规则", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, ParkChargingRules parkChargingRules) {
        List<ParkChargingRules> list = parkChargingRulesService.selectParkChargingRulesList(parkChargingRules);
        ExcelUtil<ParkChargingRules> util = new ExcelUtil<ParkChargingRules>(ParkChargingRules.class);
        util.exportExcel(response, list, "停车场计费规则数据");
    }

    /**
     * 获取停车场计费规则详细信息
     */
    @PreAuthorize("@ss.hasPermi('park:park:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id) {
        return success(parkChargingRulesService.selectParkChargingRulesById(id));
    }

    /**
     * 新增停车场计费规则
     */
    @PreAuthorize("@ss.hasPermi('park:park:add')")
    @Log(title = "停车场计费规则", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody ParkChargingRules parkChargingRules) {
        return toAjax(parkChargingRulesService.insertParkChargingRules(parkChargingRules));
    }

    /**
     * 修改停车场计费规则
     */
    @PreAuthorize("@ss.hasPermi('park:park:edit')")
    @Log(title = "停车场计费规则", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody ParkChargingRules parkChargingRules) {
        return toAjax(parkChargingRulesService.updateParkChargingRules(parkChargingRules));
    }

    /**
     * 删除停车场计费规则
     */
    @PreAuthorize("@ss.hasPermi('park:park:remove')")
    @Log(title = "停车场计费规则", businessType = BusinessType.DELETE)
    @DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids) {
        return toAjax(parkChargingRulesService.deleteParkChargingRulesByIds(ids));
    }

    @GetMapping("getParkRules")
    public AjaxResult getParkRules() {
        List<ParkChargingRules> list = this.parkChargingRulesService.getParkRules();
        return AjaxResult.success(list);
    }
}
