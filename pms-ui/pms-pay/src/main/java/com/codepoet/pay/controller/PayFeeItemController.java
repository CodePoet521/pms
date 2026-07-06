package com.codepoet.pay.controller;

import com.codepoet.common.annotation.Log;
import com.codepoet.common.constant.PmsConstants;
import com.codepoet.common.core.controller.BaseController;
import com.codepoet.common.core.domain.AjaxResult;
import com.codepoet.common.core.page.TableDataInfo;
import com.codepoet.common.enums.BusinessType;
import com.codepoet.common.utils.poi.ExcelUtil;
import com.codepoet.pay.domain.PayFeeItem;
import com.codepoet.pay.service.IPayFeeItemService;
import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.util.ObjectUtils;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpServletResponse;
import java.util.List;

/**
 * 收费项目管理Controller
 * 
 * @author CodePoet
 * @date 2024-01-15
 */
@RestController
@RequestMapping("/pay/feeItem")
public class PayFeeItemController extends BaseController
{
    @Autowired
    private IPayFeeItemService payFeeItemService;

    /**
     * 查询收费项目管理列表
     */
    @PreAuthorize("@ss.hasPermi('pay:feeItem:list')")
    @GetMapping("/list")
    public TableDataInfo list(PayFeeItem payFeeItem)
    {
        startPage();
        List<PayFeeItem> list = payFeeItemService.selectPayFeeItemList(payFeeItem);
        return getDataTable(list);
    }

    /**
     * 导出收费项目管理列表
     */
    @PreAuthorize("@ss.hasPermi('pay:feeItem:export')")
    @Log(title = "收费项目管理", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, PayFeeItem payFeeItem)
    {
        List<PayFeeItem> list = payFeeItemService.selectPayFeeItemList(payFeeItem);
        ExcelUtil<PayFeeItem> util = new ExcelUtil<PayFeeItem>(PayFeeItem.class);
        util.exportExcel(response, list, "收费项目管理数据");
    }

    /**
     * 获取收费项目管理详细信息
     */
    @PreAuthorize("@ss.hasPermi('pay:feeItem:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(payFeeItemService.selectPayFeeItemById(id));
    }

    /**
     * 新增收费项目管理
     */
    @PreAuthorize("@ss.hasPermi('pay:feeItem:add')")
    @Log(title = "收费项目管理", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody PayFeeItem payFeeItem)
    {
        payFeeItem.setCreateBy(getUsername());
        return toAjax(payFeeItemService.insertPayFeeItem(payFeeItem));
    }

    /**
     * 修改收费项目管理
     */
    @PreAuthorize("@ss.hasPermi('pay:feeItem:edit')")
    @Log(title = "收费项目管理", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody PayFeeItem payFeeItem)
    {
        payFeeItem.setUpdateBy(getUsername());
        return toAjax(payFeeItemService.updatePayFeeItem(payFeeItem));
    }

    /**
     * 删除收费项目管理
     */
    @PreAuthorize("@ss.hasPermi('pay:feeItem:remove')")
    @Log(title = "收费项目管理", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(payFeeItemService.deletePayFeeItemByIds(ids));
    }


    /**
     * 获取押金类收费项目
     */
    @PreAuthorize("@ss.hasPermi('pay:feeItem:query')")
    @GetMapping(value = "/getDepositPayFeeItem")
    public AjaxResult getDepositPayFeeItem()
    {
        PayFeeItem payFeeItem=new PayFeeItem();
        payFeeItem.setType(PmsConstants.PAY_FEE_ITEM_TYPE_DEPOSIT);
        List<PayFeeItem> payFeeItems=this.payFeeItemService.selectPayFeeItemList(payFeeItem);
        return success(payFeeItems);
    }

    /**
     * 获取临时类收费项目
     */
    @PreAuthorize("@ss.hasPermi('pay:feeItem:query')")
    @GetMapping(value = "/getTempPayFeeItem")
    public AjaxResult getTempPayFeeItem()
    {
        PayFeeItem payFeeItem=new PayFeeItem();
        payFeeItem.setType(PmsConstants.PAY_FEE_ITEM_TYPE_TEMP);
        List<PayFeeItem> payFeeItems=this.payFeeItemService.selectPayFeeItemList(payFeeItem);
        return success(payFeeItems);
    }

    /**
     * 获取常规类收费项目
     */
    @PreAuthorize("@ss.hasPermi('pay:feeItem:query')")
    @GetMapping(value = "/getHousePayFeeItem")
    public AjaxResult getHousePayFeeItem()
    {
        PayFeeItem payFeeItem=new PayFeeItem();
        payFeeItem.setType(PmsConstants.PAY_FEE_ITEM_TYPE_HOUSE);
        List<PayFeeItem> payFeeItems=this.payFeeItemService.selectPayFeeItemList(payFeeItem);
        return success(payFeeItems);
    }
    /**
     * 根据出租出售类型查询默认配置项
     */
    @GetMapping("getDefaultPayFeeItemByType/{type}")
    public AjaxResult getDefaultPayFeeItemByType(@PathVariable String type){
        if(StringUtils.isEmpty(type))
        {
            return AjaxResult.error("类型不能为空");
        }
        List<PayFeeItem> payFeeItems=this.payFeeItemService.queryDefaultPayFeeItemByType(type);
        return AjaxResult.success(payFeeItems);
    }

    /**
     * 保存默认收费项目
     */
    @PostMapping("addDefaultPayItemConfig")
    public AjaxResult addDefaultPayItemConfig(String type,Long[] ids){
        if(StringUtils.isBlank(type)){
            return AjaxResult.error("配置类型不能为空");
        }
        return toAjax(this.payFeeItemService.addDefaultPayItemConfig(type,ids));
    }

    /**
     * 根据配置项目ID和类型删除默认收费项目
     */
    @DeleteMapping("delDefaultPayFeeItem/{id}/{type}")
    @Log(title = "默认收费项管理", businessType = BusinessType.DELETE)
    public AjaxResult delDefaultPayFeeItem(@PathVariable Long id,@PathVariable String type){
        if(ObjectUtils.isEmpty(id)){
            return AjaxResult.error("收费项目类型ID不能为空");
        }
        if(ObjectUtils.isEmpty(type)){
            return AjaxResult.error("类型不能为空");
        }
        return toAjax(this.payFeeItemService.delDefaultPayFeeItem(id,type));
    }


}
