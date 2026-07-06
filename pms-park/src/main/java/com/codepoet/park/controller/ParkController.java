package com.codepoet.park.controller;

import com.codepoet.common.annotation.Log;
import com.codepoet.common.core.controller.BaseController;
import com.codepoet.common.core.domain.AjaxResult;
import com.codepoet.common.core.page.TableDataInfo;
import com.codepoet.common.enums.BusinessType;
import com.codepoet.common.utils.poi.ExcelUtil;
import com.codepoet.park.domain.Park;
import com.codepoet.park.service.IParkService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpServletResponse;
import java.util.List;

/**
 * 停车场Controller
 *
 * @author CodePoet
 * @date 2023-03-08
 */
@RestController
@RequestMapping("/park/parkingLoat")
public class ParkController extends BaseController
{
    @Autowired
    private IParkService parkService;

    /**
     * 查询停车场列表
     */
    @PreAuthorize("@ss.hasPermi('park:parkingLoat:list')")
    @GetMapping("/list")
    public TableDataInfo list(Park park)
    {
        startPage();
        List<Park> list = parkService.selectParkList(park);
        return getDataTable(list);
    }

    /**
     * 导出停车场列表
     */
    @PreAuthorize("@ss.hasPermi('park:parkingLoat:export')")
    @Log(title = "停车场", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, Park park)
    {
        List<Park> list = parkService.selectParkList(park);
        ExcelUtil<Park> util = new ExcelUtil<Park>(Park.class);
        util.exportExcel(response, list, "停车场数据");
    }

    /**
     * 获取停车场详细信息
     */
    @PreAuthorize("@ss.hasPermi('park:parkingLoat:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(parkService.selectParkById(id));
    }

    /**
     * 新增停车场
     */
    @PreAuthorize("@ss.hasPermi('park:parkingLoat:add')")
    @Log(title = "停车场", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody Park park)
    {
        return toAjax(parkService.insertPark(park));
    }

    /**
     * 修改停车场
     */
    @PreAuthorize("@ss.hasPermi('park:parkingLoat:edit')")
    @Log(title = "停车场", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody Park park)
    {
        return toAjax(parkService.updatePark(park));
    }

    /**
     * 删除停车场
     */
    @PreAuthorize("@ss.hasPermi('park:parkingLoat:remove')")
    @Log(title = "停车场", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(parkService.deleteParkByIds(ids));
    }

    @GetMapping("getAllParkingLoat")
    public AjaxResult getAllParkingLoat(){
        List<Park> list = this.parkService.getAllParkingLoat();
        return AjaxResult.success(list);
    }
}
