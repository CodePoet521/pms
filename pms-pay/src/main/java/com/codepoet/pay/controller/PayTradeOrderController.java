package com.codepoet.pay.controller;

import cn.hutool.core.lang.Assert;
import com.codepoet.common.annotation.Log;
import com.codepoet.common.constant.PmsConstants;
import com.codepoet.common.core.controller.BaseController;
import com.codepoet.common.core.domain.AjaxResult;
import com.codepoet.common.core.page.TableDataInfo;
import com.codepoet.common.enums.BusinessType;
import com.codepoet.pay.config.AlipayProperties;
import com.codepoet.pay.domain.PayTradeOrder;
import com.codepoet.pay.domain.PayTradeOrderItem;
import com.codepoet.pay.dto.PayTradeOrderDTO;
import com.codepoet.pay.pay.PayService;
import com.codepoet.pay.service.IPayTradeOrderService;
import com.codepoet.pay.utils.ExportOrderUtils;
import io.swagger.annotations.ApiOperation;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;
import java.util.Map;

/**
 * 支付订单Controller
 * 
 * @author CodePoet
 * @date 2024-01-19
 */
@RestController
@RequestMapping("/pay/order")
public class PayTradeOrderController extends BaseController
{
    @Autowired
    private IPayTradeOrderService payTradeOrderService;

    @Autowired
    private PayService payService;

    @Autowired
    private AlipayProperties properties;


    /**
     * 收银台--保存订单
     */
    @PreAuthorize("@ss.hasPermi('pay:order:add')")
    @Log(title = "收银台-保存订单", businessType = BusinessType.INSERT)
    @PostMapping("addPayTradeOrder")
    @ApiOperation("收银台--保存订单")
    public AjaxResult addPayTradeOrder(@RequestBody @Validated PayTradeOrderDTO payTradeOrderDTO)
    {
        return toAjax(payTradeOrderService.addPayTradeOrder(payTradeOrderDTO));
    }

    /**
     * 查询支付订单列表
     */
    @PreAuthorize("@ss.hasPermi('pay:order:list')")
    @GetMapping("/listTradeOrder")
    public TableDataInfo listTradeOrder(PayTradeOrder payTradeOrder)
    {
        startPage();
        List<PayTradeOrder> list = payTradeOrderService.selectPayTradeOrderList(payTradeOrder);
        return getDataTable(list);
    }


    /**
     * 根据主订单ID查询订单详情
     */
    @GetMapping("/queryTradeOrderItemByTradeId/{id}")
    public AjaxResult queryTradeOrderItemByTradeId(@PathVariable String id){
        List<PayTradeOrderItem> payTradeOrderItems=payTradeOrderService.queryTradeOrderItemByTradeId(id);
        return AjaxResult.success(payTradeOrderItems);
    }


    /**
     * 创建一个支付宝的支付订单
     */
    @GetMapping("/createPayOrder/{outTradeNo}")
    @ApiOperation("创建一个支付宝的支付订单")
    public AjaxResult createPayOrder(@PathVariable String outTradeNo){
        //根据订单号查询订单
        PayTradeOrder payTradeOrder = this.payTradeOrderService.selectPayTradeOrderById(outTradeNo);
        Assert.notNull(payTradeOrder,"【"+outTradeNo+"】的订单不存在");
        if(payTradeOrder.getState().equals(PmsConstants.PAY_ORDER_STATE_0)||payTradeOrder.getState().equals(PmsConstants.PAY_ORDER_STATE_1)){
            String subject=payTradeOrder.getSubject();
            String totalAmount=payTradeOrder.getReceivableAmount().toString();
            String undiscountableAmount="0";
            String body=payTradeOrder.getBody();
            String notifyUrl= properties.getNotifyUrl();
            //拿二维码地址
            Map<String, Object> map = payService.pay(outTradeNo, subject, totalAmount, undiscountableAmount, notifyUrl);
            if(!map.get("code").equals(200)){
                return AjaxResult.error("唤起支付失败 "+map.get("msg"));
            }
            //得到二维码的地址
            String qrCode=map.get("qrCode").toString();
            //给前端
            return AjaxResult.success("操作成功",qrCode);
        }
        return AjaxResult.error("【"+outTradeNo+"】的订单状态不是【创建】或者【支付中】，不能发起支付");
    }

    /**
     * 根据支付订单ID检查订单支付状态
     */
    @GetMapping("/checkOrderStateTradeId/{tradeId}")
    @ApiOperation("根据支付订单ID检查订单支付状态")
    public AjaxResult checkOrderStateTradeId(@PathVariable String tradeId){
        PayTradeOrder payTradeOrder = this.payTradeOrderService.selectPayTradeOrderById(tradeId);
        boolean flag=false;//订单状态不是支付成功
        if (payTradeOrder.getState().equals(PmsConstants.PAY_ORDER_STATE_2)) {
            flag=true;
        }
        return AjaxResult.success(flag);
    }



    /**
     * 导出支付订单列表
     */
    @PreAuthorize("@ss.hasPermi('pay:order:export')")
    @Log(title = "支付订单", businessType = BusinessType.EXPORT)
    @PostMapping("/exportTradeOrder/{id}")
    public void export(HttpServletResponse response, @PathVariable String id)
    {
        //查询订单数据
        PayTradeOrder payTradeOrder = this.payTradeOrderService.selectPayTradeOrderById(id);
        //查询订单ID查询详情
        List<PayTradeOrderItem> payTradeOrderItems=this.payTradeOrderService.queryTradeOrderItemByTradeId(id);
        Assert.notNull(payTradeOrder,"订单不存在");
        response.setContentType("application/vnd.openxmlformats-officedocument.spreadsheetml.sheet");
        response.setCharacterEncoding("utf-8");
        //导出订单和详情详情数据
        XSSFWorkbook workbook= ExportOrderUtils.exportOrderExcel(payTradeOrder,payTradeOrderItems);
        try {
            workbook.write(response.getOutputStream());
            workbook.close();
        } catch (IOException e) {
            e.printStackTrace();
        }
    }


}
