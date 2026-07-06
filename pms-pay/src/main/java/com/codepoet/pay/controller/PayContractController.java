package com.codepoet.pay.controller;

import cn.hutool.core.lang.Assert;
import com.codepoet.common.annotation.Log;
import com.codepoet.common.core.controller.BaseController;
import com.codepoet.common.core.domain.AjaxResult;
import com.codepoet.common.core.page.TableDataInfo;
import com.codepoet.common.enums.BusinessType;
import com.codepoet.pay.domain.PayContract;
import com.codepoet.pay.domain.PayContractFee;
import com.codepoet.pay.domain.PayFeeItem;
import com.codepoet.pay.dto.PayContractAddDTO;
import com.codepoet.pay.service.IPayContractService;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 出租出售合同Controller
 * 
 * @author CodePoet
 * @date 2024-01-16
 */
@RestController
@RequestMapping("/pay/contract")
@Api(tags = "出租出售合同相关的API")
public class PayContractController extends BaseController
{
    @Autowired
    private IPayContractService payContractService;


    /**
     * 新增出租出售合同
     */
    @PreAuthorize("@ss.hasPermi('pay:contract:add')")
    @Log(title = "出租出售合同", businessType = BusinessType.INSERT)
    @PostMapping("addContract")
    public AjaxResult addContract(@RequestBody @Validated PayContractAddDTO payContractAddDTO)
    {
        return toAjax(payContractService.insertPayContract(payContractAddDTO));
    }

    /**
     * 根据商铺ID查询当前商品的所有合同信息
     */
    @PreAuthorize("@ss.hasPermi('pay:contract:query')")
    @GetMapping("listContractByHouseId")
    @ApiOperation("根据商铺ID查询当前商品的所有合同信息")
    public AjaxResult listContractByHouseId(Long houseId)
    {
        Assert.notNull(houseId,"商铺ID不能为空");//为空会抛IllegalArgumentException
        List<PayContract> payContractList=this.payContractService.queryContractsByHouseId(houseId);
        return AjaxResult.success(payContractList);
    }


    /**
     * 根据合同ID撤销合同
     */
    @PreAuthorize("@ss.hasPermi('pay:contract:cancel')")
    @GetMapping("/cancelContract/{id}")
    @ApiOperation("根据合同ID撤销合同")
    public AjaxResult cancelContract(@PathVariable Long id)
    {
        int row=this.payContractService.cancelContract(id);
        return toAjax(row>0);
    }

    /**
     * 根据合同ID查询合同的收费项目
     */
    @PreAuthorize("@ss.hasPermi('pay:contract:list')")
    @GetMapping("/listContractFeeItemByContractId/{id}")
    @ApiOperation("根据商铺ID和其它条件查询合同列表")
    public AjaxResult listContractFeeItemByContractId(@PathVariable Long id)
    {
        Assert.notNull(id,"合同ID不能为空");
        List<PayContractFee> list = payContractService.listContractFeeItemByContractId(id);
        return AjaxResult.success(list);
    }

    /**
     * 查询出租出售合同列表
     */
    @PreAuthorize("@ss.hasPermi('pay:contract:list')")
    @GetMapping("/listBillContract")
    @ApiOperation("查询出租出售合同列表")
    public TableDataInfo listBillContract(PayContract payContract)
    {
        startPage();
        List<PayContract> list = payContractService.selectPayContractList(payContract);
        return getDataTable(list);
    }


    /**
     * 根据合同ID查询当前合同待收费的项目
     */
    @PreAuthorize("@ss.hasPermi('pay:contract:list')")
    @GetMapping("getContractFeeItemsByContractId/{contractId}")
    @ApiOperation("根据合同ID查询当前合同待收费的项目")
    public AjaxResult getContractFeeItemsByContractId(@PathVariable Long contractId){
        List<PayFeeItem> payFeeItemList=this.payContractService.getContractFeeItemsByContractId(contractId);
        return AjaxResult.success(payFeeItemList);
    }
}
