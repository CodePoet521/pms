package com.codepoet.pay.controller;

import cn.hutool.core.lang.Assert;
import com.codepoet.asset.domain.AssetBuilding;
import com.codepoet.asset.domain.AssetHouse;
import com.codepoet.asset.domain.AssetHouseBlock;
import com.codepoet.asset.service.IAssetBuildingService;
import com.codepoet.asset.service.IAssetHouseBlockService;
import com.codepoet.asset.service.IAssetHouseService;
import com.codepoet.common.annotation.Log;
import com.codepoet.common.constant.PmsConstants;
import com.codepoet.common.core.controller.BaseController;
import com.codepoet.common.core.domain.AjaxResult;
import com.codepoet.common.core.page.TableDataInfo;
import com.codepoet.common.enums.BusinessType;
import com.codepoet.common.utils.poi.ExcelUtil;
import com.codepoet.owner.domain.OwnerUser;
import com.codepoet.owner.service.IOwnerUserService;
import com.codepoet.pay.domain.PayContract;
import com.codepoet.pay.domain.PayOrder;
import com.codepoet.pay.service.IPayContractService;
import com.codepoet.pay.service.IPayOrderService;
import io.swagger.annotations.ApiOperation;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpServletResponse;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 订单项目Controller
 * 
 * @author CodePoet
 * @date 2024-01-18
 */
@RestController
@RequestMapping("/pay/order")
public class PayOrderController extends BaseController
{
    @Autowired
    private IPayOrderService payOrderService;

    @Autowired
    private IAssetHouseService assetHouseService;

    @Autowired
    private IOwnerUserService ownerUserService;

    @Autowired
    private IAssetBuildingService assetBuildingService;

    @Autowired
    private IAssetHouseBlockService assetHouseBlockService;

    @Autowired
    private IPayContractService payContractService;


    /**
     *添加收费项目创建订单
     * contractId=1&ids=1&ids=2&ids=4
     */
    @GetMapping("/addOrderNormal")
    @ApiOperation("添加收费项目创建订单")
    public AjaxResult addOrderNormal(@RequestParam("contractId") Long contractId, Long [] ids){
        Assert.notNull(contractId,"合同编号不能为空");
        Assert.notEmpty(ids,"收费项目不能为空");
        return toAjax(this.payOrderService.addOrderNormal(contractId,ids));
    }


    /**
     * 根据商铺ID查询所有信息
     * 商圈(blockContent)
     * 楼栋(buildingContent)
     * 合同(contractContent)
     * 商铺(houseContent)
     * 业主(ownerUserContent)
     * 收费项目列表(payOrderList)
     */
    @GetMapping("getAllContentByHouseId/{houseId}")
    @ApiOperation("根据商铺ID查询所有信息")
    public AjaxResult getAllContentByHouseId(@PathVariable("houseId") Long houseId){
        //创建返回的data
        Map<String,Object> data=new HashMap<>();
        //根据houseId查询
        AssetHouse assetHouse = this.assetHouseService.selectAssetHouseById(houseId);
        Assert.notNull(assetHouse,"商铺信息不存在");
        Assert.isFalse(assetHouse.getState().equals(PmsConstants.HOUSE_TYPE_EMPTY),"当前商铺状态为【空置】状态，不存在【正常】的合同信息");
        data.put("houseContent",assetHouse);

        //根据bulidingId查询楼栋信息
        AssetBuilding assetBuilding = this.assetBuildingService.selectAssetBuildingById(assetHouse.getBuildingId());
        Assert.notNull(assetBuilding,"楼栋信息不存在");
        data.put("buildingContent",assetBuilding);

        //根据blockId查询商圈信息
        AssetHouseBlock assetHouseBlock = this.assetHouseBlockService.selectAssetHouseBlockById(assetHouse.getBlockId());
        Assert.notNull(assetHouseBlock,"商圈信息不存在");
        data.put("blockContent",assetHouseBlock);

        //根据houseId和正常的状态查询一个合同数据
        PayContract payContract=this.payContractService.queryContractByHouseIdAndState(houseId, PmsConstants.PAY_CONTRACT_STATE_1);
        Assert.notNull(payContract,"合同信息不存在");
        data.put("contractContent",payContract);

        //查询业主
        OwnerUser ownerUser = this.ownerUserService.selectOwnerUserById(payContract.getOwnerId());
        Assert.notNull(ownerUser,"业主信息不存在");
        data.put("ownerUserContent",ownerUser);
        //根据合同ID查询收费项目
        List<PayOrder> payOrderList = this.payOrderService.queryPayOrderByContractId(payContract.getId());
        if(payOrderList==null){
            payOrderList=new ArrayList<>();
        }
        data.put("payOrderList",payOrderList);
        return AjaxResult.success(data);
    }

    /**
     * 查询订单项目列表
     */
    @PreAuthorize("@ss.hasPermi('pay:order:list')")
    @GetMapping("/list")
    public TableDataInfo list(PayOrder payOrder)
    {
        startPage();
        List<PayOrder> list = payOrderService.selectPayOrderList(payOrder);
        return getDataTable(list);
    }

    /**
     * 导出订单项目列表
     */
    @PreAuthorize("@ss.hasPermi('pay:order:export')")
    @Log(title = "订单项目", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, PayOrder payOrder)
    {
        List<PayOrder> list = payOrderService.selectPayOrderList(payOrder);
        ExcelUtil<PayOrder> util = new ExcelUtil<PayOrder>(PayOrder.class);
        util.exportExcel(response, list, "订单项目数据");
    }


}
