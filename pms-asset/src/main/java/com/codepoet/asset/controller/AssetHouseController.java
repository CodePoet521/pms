package com.codepoet.asset.controller;

import com.codepoet.asset.domain.AssetBuilding;
import com.codepoet.asset.domain.AssetHouse;
import com.codepoet.asset.domain.AssetHouseBlock;
import com.codepoet.asset.model.TreeOptions;
import com.codepoet.asset.service.IAssetBuildingService;
import com.codepoet.asset.service.IAssetHouseBlockService;
import com.codepoet.asset.service.IAssetHouseService;
import com.codepoet.asset.vo.AssetBuildingVO;
import com.codepoet.asset.vo.AssetHouseImpVO;
import com.codepoet.asset.vo.AssetHouseVO;
import com.codepoet.common.annotation.Log;
import com.codepoet.common.core.controller.BaseController;
import com.codepoet.common.core.domain.AjaxResult;
import com.codepoet.common.core.page.TableDataInfo;
import com.codepoet.common.enums.BusinessType;
import com.codepoet.common.utils.poi.ExcelUtil;
import io.swagger.annotations.ApiOperation;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpServletResponse;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

/**
 * 商铺管理Controller
 * 
 * @author CodePoet
 * @date 2024-01-13
 */
@RestController
@RequestMapping("/asset/house")
public class AssetHouseController extends BaseController
{
    @Autowired
    private IAssetHouseService assetHouseService;

    @Autowired
    private IAssetHouseBlockService assetHouseBlockService;

    @Autowired
    private IAssetBuildingService assetBuildingService;

    /**
     * 查询商铺管理列表
     */
    @PreAuthorize("@ss.hasPermi('asset:house:list')")
    @GetMapping("/list")
    public TableDataInfo list(AssetHouse assetHouse)
    {
        startPage();
        List<AssetHouseVO> list = assetHouseService.selectAssetHouseList(assetHouse);
        return getDataTable(list);
    }

    /**
     * 导出商铺管理列表
     */
    @PreAuthorize("@ss.hasPermi('asset:house:export')")
    @Log(title = "商铺管理", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, AssetHouse assetHouse)
    {
        List<AssetHouseVO> list = assetHouseService.selectAssetHouseList(assetHouse);
        ExcelUtil<AssetHouseVO> util = new ExcelUtil<>(AssetHouseVO.class);
        util.exportExcel(response, list, "商铺管理数据");
    }

    /**
     * 获取商铺管理详细信息
     */
    @PreAuthorize("@ss.hasPermi('asset:house:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(assetHouseService.selectAssetHouseById(id));
    }

    /**
     * 新增商铺管理
     */
    @PreAuthorize("@ss.hasPermi('asset:house:add')")
    @Log(title = "商铺管理", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody AssetHouse assetHouse)
    {
        //处理完整编号 商圈code+楼栋的code
        Long blockId = assetHouse.getBlockId();
        Long buildingId = assetHouse.getBuildingId();
        AssetBuilding assetBuilding = assetBuildingService.selectAssetBuildingById(buildingId);
        AssetHouseBlock houseBlock = assetHouseBlockService.selectAssetHouseBlockById(blockId);
        String name=houseBlock.getCode()+"-"+assetBuilding.getNumber()+"-"+assetHouse.getFloor()+"-"+assetHouse.getCode();
        assetHouse.setName(name);
        assetHouse.setCreateBy(getUsername());
        assetHouse.setCreateTime(new Date());
        return toAjax(assetHouseService.insertAssetHouse(assetHouse));
    }

    /**
     * 修改商铺管理
     */
    @PreAuthorize("@ss.hasPermi('asset:house:edit')")
    @Log(title = "商铺管理", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody AssetHouse assetHouse)
    {
        //处理完整编号 商圈code+楼栋的code
        Long blockId = assetHouse.getBlockId();
        Long buildingId = assetHouse.getBuildingId();
        AssetBuilding assetBuilding = assetBuildingService.selectAssetBuildingById(buildingId);
        AssetHouseBlock houseBlock = assetHouseBlockService.selectAssetHouseBlockById(blockId);
        String name=houseBlock.getCode()+"-"+assetBuilding.getNumber()+"-"+assetHouse.getFloor()+"-"+assetHouse.getCode();
        assetHouse.setName(name);
        assetHouse.setUpdateBy(getUsername());
        assetHouse.setUpdateTime(new Date());
        return toAjax(assetHouseService.updateAssetHouse(assetHouse));
    }

    /**
     * 删除商铺管理
     */
    @PreAuthorize("@ss.hasPermi('asset:house:remove')")
    @Log(title = "商铺管理", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(assetHouseService.deleteAssetHouseByIds(ids));
    }

    /**
     * 获取所有的商铺信息不分页
     */
    @GetMapping("getAllHouses")
    public AjaxResult getAllHouses(){
        List<AssetHouseVO> assetHouseVos = this.assetHouseService.selectAssetHouseList(new AssetHouse());
        return AjaxResult.success(assetHouseVos);
    }

    /**
     * 根据商铺ID查询商铺信息
     {
     "msg": "操作成功",
     "code": 200,
     "data": {
     "houseName": "JRG-B26-1-102",
     "buildingName": "B27栋",
     "code": "102",
     "address": "光谷大道109号",
     "blockName": "光谷金融港",
     "floor": "1"
     }
     }
     */
    @GetMapping("getAllResourceByHouseId/{id}")
    public AjaxResult getAllResourceByHouseId(@PathVariable Long id){
        AssetHouseImpVO assetHouseImpVo = this.assetHouseService.queryAllResourceByHouseId(id);
        return AjaxResult.success(assetHouseImpVo);
    }


    /**
     * 查询商圈、楼栋、商铺的三级联数据
     */
    @ApiOperation("查询商圈、楼栋、商铺的三级联数据")
    @GetMapping("getAllHouseCascade")
    public AjaxResult getAllHouseCascade(){
        List<TreeOptions> treeOptions=new ArrayList<>();
        //查询所有商圈数据
        List<AssetHouseBlock> blockList = this.assetHouseBlockService.selectAssetHouseBlockList(null);
        //查询所有楼栋数据
        List<AssetBuildingVO> buildingList = this.assetBuildingService.selectAssetBuildingList(null);
        //查询商铺数据
        List<AssetHouseVO> assetHouseVOList = this.assetHouseService.selectAssetHouseList(null);
        //组装
        blockList.forEach(block -> {
            TreeOptions blockOption = new TreeOptions(block.getId().toString(), block.getName());
            //根据商圈ID找加楼栋数据
            for (AssetBuildingVO assetBuildingVO : buildingList) {
                if (block.getId().equals(assetBuildingVO.getBlockId())) {
                    TreeOptions bulidingOption = new TreeOptions(assetBuildingVO.getId().toString(), assetBuildingVO.getName());
                    for (AssetHouseVO assetHouseVO : assetHouseVOList) {
                        if(assetHouseVO.getBuildingId().equals(assetBuildingVO.getId())){
                            TreeOptions houseOption=new TreeOptions(assetHouseVO.getId().toString(),assetHouseVO.getName());
                            bulidingOption.getChildren().add(houseOption) ;
                        }
                    }
                    blockOption.getChildren().add(bulidingOption);
                }
            }
            //放到treeOptions
            treeOptions.add(blockOption);
        });
        return AjaxResult.success(treeOptions);
    }
}
