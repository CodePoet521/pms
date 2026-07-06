package com.codepoet.pay.controller;

import com.codepoet.common.annotation.Log;
import com.codepoet.common.core.controller.BaseController;
import com.codepoet.common.core.domain.AjaxResult;
import com.codepoet.common.core.page.TableDataInfo;
import com.codepoet.common.enums.BusinessType;
import com.codepoet.common.utils.poi.ExcelUtil;
import com.codepoet.pay.domain.PayPrestore;
import com.codepoet.pay.domain.PayPrestoreAccount;
import com.codepoet.pay.service.IPayPrestoreAccountService;
import com.codepoet.pay.service.IPayPrestoreService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpServletResponse;
import java.util.List;

/**
 * 预存Controller
 * 
 * @author CodePoet
 * @date 2024-01-15
 */
@RestController
@RequestMapping("/pay/prestore")
public class PayPrestoreController extends BaseController
{
    @Autowired
    private IPayPrestoreService payPrestoreService;

    @Autowired
    private IPayPrestoreAccountService payPrestoreAccountService;

    /**
     * 查询预存账号列表
     */
    @PreAuthorize("@ss.hasPermi('pay:prestore:list')")
    @GetMapping("/list")
    public TableDataInfo list(PayPrestoreAccount payPrestoreAccount)
    {
        startPage();
        List<PayPrestoreAccount> list = payPrestoreAccountService.selectPayPrestoreAccountList(payPrestoreAccount);
        return getDataTable(list);
    }

    /**
     * 查询预存记录列表
     */
    @PreAuthorize("@ss.hasPermi('pay:prestore:list')")
    @GetMapping("/listPrestoreRecodePage")
    public TableDataInfo listPrestoreRecodePage(PayPrestore prestore)
    {
        startPage();
        List<PayPrestore> list = payPrestoreService.selectPayPrestoreList(prestore);
        return getDataTable(list);
    }

    /**
     * 导出预存列表
     */
    @PreAuthorize("@ss.hasPermi('pay:prestore:export')")
    @Log(title = "预存", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, PayPrestore payPrestore)
    {
        List<PayPrestore> list = payPrestoreService.selectPayPrestoreList(payPrestore);
        ExcelUtil<PayPrestore> util = new ExcelUtil<PayPrestore>(PayPrestore.class);
        util.exportExcel(response, list, "预存数据");
    }

    /**
     * 获取预存详细信息
     */
    @PreAuthorize("@ss.hasPermi('pay:prestore:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(payPrestoreService.selectPayPrestoreById(id));
    }

    /**
     * 新增预存
     */
    @PreAuthorize("@ss.hasPermi('pay:prestore:add')")
    @Log(title = "预存--添加", businessType = BusinessType.INSERT)
    @PostMapping("addPay")
    public AjaxResult addPay(@RequestBody PayPrestore payPrestore)
    {
        PayPrestore prestore = payPrestoreService.insertPayPrestore(payPrestore);
        return AjaxResult.success(prestore);
    }

    @PreAuthorize("@ss.hasPermi('pay:prestore:add')")
    @Log(title = "费用预存确定", businessType = BusinessType.INSERT)
    @PostMapping("confirmPay/{id}")
    public AjaxResult confirmPay(@PathVariable Long id)
    {
        return toAjax(this.payPrestoreService.confirmPay(id));
    }


    /**
     * 根据业主ID查询当前业主的所有预存款
     */
    @PreAuthorize("@ss.hasPermi('pay:prestore:add')")
    @GetMapping("getPayPrestoreAccountByUserOwnerId/{id}")
    public AjaxResult getPayPrestoreAccountByUserOwnerId(@PathVariable Long id)
    {
        PayPrestoreAccount account=this.payPrestoreService.queryPayPrestoreAccountByUserOwnerId(id);
        return AjaxResult.success(account);
    }

    /**
     * 新增费用预存[退费]
     */
    @PreAuthorize("@ss.hasPermi('pay:prestore:add')")
    @Log(title = "预存", businessType = BusinessType.INSERT)
    @PostMapping("addRefund")
    public AjaxResult addRefund(@RequestBody PayPrestore payPrestore)
    {
        PayPrestore prestore = this.payPrestoreService.addRefund(payPrestore);
        return AjaxResult.success(prestore);
    }

    /**
     * 费用退还确定
     * @param id
     * @return
     */
    @PreAuthorize("@ss.hasPermi('pay:prestore:add')")
    @Log(title = "费用退还确定", businessType = BusinessType.INSERT)
    @PostMapping("confirmRefund/{id}")
    public AjaxResult confirmRefund(@PathVariable Long id)
    {
        return toAjax(this.payPrestoreService.confirmRefund(id));
    }
}
