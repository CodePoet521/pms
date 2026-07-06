package com.codepoet.asset.controller;

import com.codepoet.asset.domain.AssetHouseBlock;
import com.codepoet.asset.service.IAssetHouseBlockService;
import com.codepoet.common.annotation.Log;
import com.codepoet.common.core.controller.BaseController;
import com.codepoet.common.core.domain.AjaxResult;
import com.codepoet.common.core.page.TableDataInfo;
import com.codepoet.common.enums.BusinessType;
import com.codepoet.common.utils.poi.ExcelUtil;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpServletResponse;
import java.util.List;

/**
 * 商圈管理Controller
 * 
 * @author CodePoet
 * @date 2024-01-13
 */
@RestController
@RequestMapping("/asset/block")
public class AssetHouseBlockController extends BaseController
{
    @Autowired
    private IAssetHouseBlockService assetHouseBlockService;

    /**
     * 查询商圈管理列表
     */
    @PreAuthorize("@ss.hasPermi('asset:block:list')")
    @GetMapping("/list")
    public TableDataInfo list(AssetHouseBlock assetHouseBlock)
    {
        startPage();
        List<AssetHouseBlock> list = assetHouseBlockService.selectAssetHouseBlockList(assetHouseBlock);
        return getDataTable(list);
    }

    /**
     * 导出商圈管理列表
     */
    @PreAuthorize("@ss.hasPermi('asset:block:export')")
    @Log(title = "商圈管理", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, AssetHouseBlock assetHouseBlock)
    {
        List<AssetHouseBlock> list = assetHouseBlockService.selectAssetHouseBlockList(assetHouseBlock);
        ExcelUtil<AssetHouseBlock> util = new ExcelUtil<AssetHouseBlock>(AssetHouseBlock.class);
        util.exportExcel(response, list, "商圈管理数据");
    }

    /**
     * 获取商圈管理详细信息
     */
    @PreAuthorize("@ss.hasPermi('asset:block:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(assetHouseBlockService.selectAssetHouseBlockById(id));
    }

    /**
     * 新增商圈管理
     */
    @PreAuthorize("@ss.hasPermi('asset:block:add')")
    @Log(title = "商圈管理", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody AssetHouseBlock assetHouseBlock)
    {
        return toAjax(assetHouseBlockService.insertAssetHouseBlock(assetHouseBlock));
    }

    /**
     * 修改商圈管理
     */
    @PreAuthorize("@ss.hasPermi('asset:block:edit')")
    @Log(title = "商圈管理", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody AssetHouseBlock assetHouseBlock)
    {
        return toAjax(assetHouseBlockService.updateAssetHouseBlock(assetHouseBlock));
    }

    /**
     * 删除商圈管理
     */
    @PreAuthorize("@ss.hasPermi('asset:block:remove')")
    @Log(title = "商圈管理", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(assetHouseBlockService.deleteAssetHouseBlockByIds(ids));
    }

    /**
     * 查询所有商圈不分页
     */
    @PreAuthorize("@ss.hasPermi('asset:block:list')")
    @GetMapping("/listAllBlock")
    public AjaxResult listAllBlock()
    {
        List<AssetHouseBlock> list = assetHouseBlockService.selectAssetHouseBlockList(null);
        return AjaxResult.success(list);
    }
}
