package com.codepoet.asset.controller;

import com.codepoet.asset.domain.AssetBuilding;
import com.codepoet.asset.domain.AssetHouseBlock;
import com.codepoet.asset.model.TreeOptions;
import com.codepoet.asset.service.IAssetBuildingService;
import com.codepoet.asset.service.IAssetHouseBlockService;
import com.codepoet.asset.vo.AssetBuildingVO;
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
import java.util.ArrayList;
import java.util.List;

/**
 * 楼栋管理Controller
 * 
 * @author CodePoet
 * @date 2024-01-13
 */
@RestController
@RequestMapping("/asset/building")
public class AssetBuildingController extends BaseController
{
    @Autowired
    private IAssetBuildingService assetBuildingService;

    @Autowired
    private IAssetHouseBlockService assetHouseBlockService;

    /**
     * 查询楼栋管理列表
     */
    @PreAuthorize("@ss.hasPermi('asset:building:list')")
    @GetMapping("/list")
    public TableDataInfo list(AssetBuilding assetBuilding)
    {
        startPage();
        List<AssetBuildingVO> list = assetBuildingService.selectAssetBuildingList(assetBuilding);
        return getDataTable(list);
    }

    /**
     * 导出楼栋管理列表
     */
    @PreAuthorize("@ss.hasPermi('asset:building:export')")
    @Log(title = "楼栋管理", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, AssetBuilding assetBuilding)
    {
        List<AssetBuildingVO> list = assetBuildingService.selectAssetBuildingList(assetBuilding);
        ExcelUtil<AssetBuildingVO> util = new ExcelUtil<>(AssetBuildingVO.class);
        util.exportExcel(response, list, "楼栋管理数据");
    }

    /**
     * 获取楼栋管理详细信息
     */
    @PreAuthorize("@ss.hasPermi('asset:building:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(assetBuildingService.selectAssetBuildingById(id));
    }

    /**
     * 新增楼栋管理
     */
    @PreAuthorize("@ss.hasPermi('asset:building:add')")
    @Log(title = "楼栋管理", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody AssetBuilding assetBuilding)
    {
        return toAjax(assetBuildingService.insertAssetBuilding(assetBuilding));
    }

    /**
     * 修改楼栋管理
     */
    @PreAuthorize("@ss.hasPermi('asset:building:edit')")
    @Log(title = "楼栋管理", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody AssetBuilding assetBuilding)
    {
        return toAjax(assetBuildingService.updateAssetBuilding(assetBuilding));
    }

    /**
     * 删除楼栋管理
     */
    @PreAuthorize("@ss.hasPermi('asset:building:remove')")
    @Log(title = "楼栋管理", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(assetBuildingService.deleteAssetBuildingByIds(ids));
    }

    /**
     * 查询商圈楼栋的级联数据
     * [{
     *         value: 'zhinan',
     *         label: '指南',
     *         children: [{
     *           value: 'shejiyuanze',
     *           label: '设计原则'
     *         }, {
     *           value: 'daohang',
     *           label: '导航'
     *         }]
     * @return
     */
    @GetMapping("getAllBuildingCascade")
    public AjaxResult getAllBuildingCascade(){
        List<TreeOptions> treeOptions=new ArrayList<>();
        //查询所有商圈数据
        List<AssetHouseBlock> blockList = this.assetHouseBlockService.selectAssetHouseBlockList(null);
        //查询所有楼栋数据
        List<AssetBuildingVO> buildingList = this.assetBuildingService.selectAssetBuildingList(null);
        //组装
        blockList.forEach(block -> {
            TreeOptions blockOption = new TreeOptions(block.getId().toString(), block.getName());
            //根据商圈ID找加楼栋数据
            buildingList.forEach(assetBuildingVO -> {
                if(block.getId().equals(assetBuildingVO.getBlockId())){
                    blockOption.getChildren().add(new TreeOptions(assetBuildingVO.getId().toString(), assetBuildingVO.getName()));
                }
            });
            //放到treeOptions
            treeOptions.add(blockOption);
        });
        return AjaxResult.success(treeOptions);
    }
}
