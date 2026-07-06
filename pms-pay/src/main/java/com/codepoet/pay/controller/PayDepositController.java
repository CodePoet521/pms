package com.codepoet.pay.controller;

import cn.hutool.core.util.IdUtil;
import com.codepoet.common.annotation.Log;
import com.codepoet.common.constant.PmsConstants;
import com.codepoet.common.core.controller.BaseController;
import com.codepoet.common.core.domain.AjaxResult;
import com.codepoet.common.core.page.TableDataInfo;
import com.codepoet.common.enums.BusinessType;
import com.codepoet.common.utils.StringUtils;
import com.codepoet.common.utils.poi.ExcelUtil;
import com.codepoet.pay.domain.PayDeposit;
import com.codepoet.pay.service.IPayDepositService;
import com.codepoet.system.service.ISysConfigService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.util.ObjectUtils;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpServletResponse;
import java.util.Date;
import java.util.List;

/**
 * 押金管理Controller
 * 
 * @author CodePoet
 * @date 2024-01-15
 */
@RestController
@RequestMapping("/pay/deposit")
public class PayDepositController extends BaseController
{
    @Autowired
    private IPayDepositService payDepositService;

    @Autowired
    private ISysConfigService sysConfigService;

    /**
     * 查询押金管理列表
     */
    @PreAuthorize("@ss.hasPermi('pay:deposit:list')")
    @GetMapping("/list")
    public TableDataInfo list(PayDeposit payDeposit)
    {
        startPage();
        List<PayDeposit> list = payDepositService.selectPayDepositList(payDeposit);
        return getDataTable(list);
    }

    /**
     * 导出押金管理列表
     */
    @PreAuthorize("@ss.hasPermi('pay:deposit:export')")
    @Log(title = "押金管理", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, PayDeposit payDeposit)
    {
        List<PayDeposit> list = payDepositService.selectPayDepositList(payDeposit);
        ExcelUtil<PayDeposit> util = new ExcelUtil<PayDeposit>(PayDeposit.class);
        util.exportExcel(response, list, "押金管理数据");
    }

    /**
     * 获取押金管理详细信息
     */
    @PreAuthorize("@ss.hasPermi('pay:deposit:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(payDepositService.selectPayDepositById(id));
    }

    /**
     * 新增押金管理
     */
    @PreAuthorize("@ss.hasPermi('pay:deposit:add')")
    @Log(title = "押金管理", businessType = BusinessType.INSERT)
    @PostMapping("addDeposit")
    public AjaxResult add(@RequestBody PayDeposit payDeposit)
    {
        payDeposit.setState(PmsConstants.PAY_ORDER_STATE_0);
        payDeposit.setCreateBy(getUsername());
        //生成支付单号
        String prefix = sysConfigService.selectConfigByKey(PmsConstants.PREFIX_PAY_DEPOSIT_YJ);
        if (!StringUtils.hasText(prefix)) {
            return AjaxResult.error("没有配置订单编号的前缀");
        }
        payDeposit.setPayNo(prefix + IdUtil.getSnowflakeNextIdStr());
        return toAjax(payDepositService.insertPayDeposit(payDeposit));
    }

    /**
     * 确认收费
     */
    @PreAuthorize("@ss.hasPermi('pay:deposit:add')")
    @Log(title = "押金管理-确认收费", businessType = BusinessType.UPDATE)
    @PostMapping("confirmPay/{id}")
    public AjaxResult confirmPay(@PathVariable Long id)
    {
        synchronized (this){
            //根据ID查询订单
            PayDeposit payDeposit = this.payDepositService.selectPayDepositById(id);
            if (ObjectUtils.isEmpty(payDeposit)) {
                return AjaxResult.error("订单不存在");
            }
            if(!payDeposit.getState().equals(PmsConstants.PAY_ORDER_STATE_0)){
                return AjaxResult.error("订单状态不是【订单创建】状态，不能确认收费");
            }
            payDeposit.setState(PmsConstants.PAY_ORDER_STATE_2);//支付成功
            payDeposit.setOperateUser(getUsername());
            payDeposit.setOperateTime(new Date());
            payDeposit.setUpdateTime(new Date());
            payDeposit.setUpdateBy(getUsername());
            return toAjax(payDepositService.updatePayDeposit(payDeposit));
        }
    }

    /**
     * 押金退费管理
     */
    @PreAuthorize("@ss.hasPermi('pay:deposit:add')")
    @Log(title = "押金管理-退费", businessType = BusinessType.INSERT)
    @PostMapping("refundDeposit")
    public AjaxResult refundDeposit(@RequestBody PayDeposit payDeposit)
    {
        //取出退费方式
        String refundType = payDeposit.getRefundType();
        String remark = payDeposit.getRemark();
        synchronized (this){
            //根据ID查询订单数据
            PayDeposit deposit = this.payDepositService.selectPayDepositById(payDeposit.getId());
            if (ObjectUtils.isEmpty(deposit)) {
                return AjaxResult.error("当前订单号不存在");
            }
            if (!deposit.getState().equals(PmsConstants.PAY_ORDER_STATE_2)) {
                return AjaxResult.error("当前订单状态不是【支付成功】状态，不能进行退费操作");
            }
            deposit.setRefundType(refundType);
            deposit.setRemark(remark);
            deposit.setState(PmsConstants.PAY_ORDER_STATE_5);//已退费
            //设置退款人和退款时间
            deposit.setRefundUser(getUsername());
            deposit.setRefundTime(new Date());
            String prefix = sysConfigService.selectConfigByKey(PmsConstants.PREFIX_REFUND_DEPOSIT_YJ);
            if (!StringUtils.hasText(prefix)) {
                return AjaxResult.error("没有配置订单编号的前缀");
            }
            deposit.setRefundNo(prefix+ IdUtil.getSnowflakeNextIdStr());
            return toAjax(payDepositService.updatePayDeposit(deposit));
        }
    }
}
