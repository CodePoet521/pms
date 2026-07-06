package com.codepoet.park.controller;

import com.codepoet.common.annotation.Log;
import com.codepoet.common.core.controller.BaseController;
import com.codepoet.common.core.domain.AjaxResult;
import com.codepoet.common.core.page.TableDataInfo;
import com.codepoet.common.enums.BusinessType;
import com.codepoet.common.utils.poi.ExcelUtil;
import com.codepoet.park.domain.ParkDevice;
import com.codepoet.park.service.IParkDeviceService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpServletResponse;
import java.util.List;

/**
 * 匝道设备管理Controller
 *
 * @author CodePoet
 * @date 2023-03-08
 */
@RestController
@RequestMapping("/park/device")
public class ParkDeviceController extends BaseController
{
    @Autowired
    private IParkDeviceService parkDeviceService;

    /**
     * 查询匝道设备管理列表
     */
    @PreAuthorize("@ss.hasPermi('park:device:list')")
    @GetMapping("/list")
    public TableDataInfo list(ParkDevice parkDevice)
    {
        startPage();
        List<ParkDevice> list = parkDeviceService.selectParkDeviceList(parkDevice);
        return getDataTable(list);
    }

    /**
     * 导出匝道设备管理列表
     */
    @PreAuthorize("@ss.hasPermi('park:device:export')")
    @Log(title = "匝道设备管理", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, ParkDevice parkDevice)
    {
        List<ParkDevice> list = parkDeviceService.selectParkDeviceList(parkDevice);
        ExcelUtil<ParkDevice> util = new ExcelUtil<ParkDevice>(ParkDevice.class);
        util.exportExcel(response, list, "匝道设备管理数据");
    }

    /**
     * 获取匝道设备管理详细信息
     */
    @PreAuthorize("@ss.hasPermi('park:device:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(parkDeviceService.selectParkDeviceById(id));
    }

    /**
     * 新增匝道设备管理
     */
    @PreAuthorize("@ss.hasPermi('park:device:add')")
    @Log(title = "匝道设备管理", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody ParkDevice parkDevice)
    {
        return toAjax(parkDeviceService.insertParkDevice(parkDevice));
    }

    /**
     * 修改匝道设备管理
     */
    @PreAuthorize("@ss.hasPermi('park:device:edit')")
    @Log(title = "匝道设备管理", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody ParkDevice parkDevice)
    {
        return toAjax(parkDeviceService.updateParkDevice(parkDevice));
    }

    /**
     * 删除匝道设备管理
     */
    @PreAuthorize("@ss.hasPermi('park:device:remove')")
    @Log(title = "匝道设备管理", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(parkDeviceService.deleteParkDeviceByIds(ids));
    }
}
