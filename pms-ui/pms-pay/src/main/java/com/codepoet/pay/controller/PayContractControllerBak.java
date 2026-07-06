//package com.codepoet.pay.controller;
//
//import com.codepoet.common.annotation.Log;
//import com.codepoet.common.core.controller.BaseController;
//import com.codepoet.common.core.domain.AjaxResult;
//import com.codepoet.common.core.page.TableDataInfo;
//import com.codepoet.common.enums.BusinessType;
//import com.codepoet.common.utils.poi.ExcelUtil;
//import com.codepoet.pay.domain.PayContract;
//import com.codepoet.pay.service.IPayContractService;
//import org.springframework.beans.factory.annotation.Autowired;
//import org.springframework.security.access.prepost.PreAuthorize;
//import org.springframework.web.bind.annotation.*;
//
//import javax.servlet.http.HttpServletResponse;
//import java.util.List;
//
///**
// * 出租出售合同Controller
// *
// * @author CodePoet
// * @date 2024-01-16
// */
////@RestController
////@RequestMapping("/pay/contract")
//public class PayContractControllerBak extends BaseController
//{
//    @Autowired
//    private IPayContractService payContractService;
//
//    /**
//     * 查询出租出售合同列表
//     */
//    @PreAuthorize("@ss.hasPermi('pay:contract:list')")
//    @GetMapping("/list")
//    public TableDataInfo list(PayContract payContract)
//    {
//        startPage();
//        List<PayContract> list = payContractService.selectPayContractList(payContract);
//        return getDataTable(list);
//    }
//
//    /**
//     * 导出出租出售合同列表
//     */
//    @PreAuthorize("@ss.hasPermi('pay:contract:export')")
//    @Log(title = "出租出售合同", businessType = BusinessType.EXPORT)
//    @PostMapping("/export")
//    public void export(HttpServletResponse response, PayContract payContract)
//    {
//        List<PayContract> list = payContractService.selectPayContractList(payContract);
//        ExcelUtil<PayContract> util = new ExcelUtil<PayContract>(PayContract.class);
//        util.exportExcel(response, list, "出租出售合同数据");
//    }
//
//    /**
//     * 获取出租出售合同详细信息
//     */
//    @PreAuthorize("@ss.hasPermi('pay:contract:query')")
//    @GetMapping(value = "/{id}")
//    public AjaxResult getInfo(@PathVariable("id") Long id)
//    {
//        return success(payContractService.selectPayContractById(id));
//    }
//
//    /**
//     * 新增出租出售合同
//     */
//    @PreAuthorize("@ss.hasPermi('pay:contract:add')")
//    @Log(title = "出租出售合同", businessType = BusinessType.INSERT)
//    @PostMapping
//    public AjaxResult add(@RequestBody PayContract payContract)
//    {
//        return toAjax(payContractService.insertPayContract(payContract));
//    }
//
//}
