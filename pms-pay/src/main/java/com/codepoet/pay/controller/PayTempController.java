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
import com.codepoet.pay.domain.PayTemp;
import com.codepoet.pay.service.IPayTempService;
import com.codepoet.system.service.ISysConfigService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.util.ObjectUtils;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpServletResponse;
import java.util.Date;
import java.util.List;

/**
 * 临时收费Controller
 * 
 * @author CodePoet
 * @date 2024-01-15
 */
@RestController
@RequestMapping("/pay/temp")
public class PayTempController extends BaseController
{
    @Autowired
    private IPayTempService payTempService;

    @Autowired
    private ISysConfigService sysConfigService;

    /**
     * 查询临时收费列表
     */
    @PreAuthorize("@ss.hasPermi('pay:temp:list')")
    @GetMapping("/list")
    public TableDataInfo list(PayTemp payTemp)
    {
        startPage();
        List<PayTemp> list = payTempService.selectPayTempList(payTemp);
        return getDataTable(list);
    }

    /**
     * 导出临时收费列表
     */
    @PreAuthorize("@ss.hasPermi('pay:temp:export')")
    @Log(title = "临时收费", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, PayTemp payTemp)
    {
        List<PayTemp> list = payTempService.selectPayTempList(payTemp);
        ExcelUtil<PayTemp> util = new ExcelUtil<PayTemp>(PayTemp.class);
        util.exportExcel(response, list, "临时收费数据");
    }

    /**
     * 获取临时收费详细信息
     */
    @PreAuthorize("@ss.hasPermi('pay:temp:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(payTempService.selectPayTempById(id));
    }

    /**
     * 新增临时收费
     */
    @PreAuthorize("@ss.hasPermi('pay:temp:add')")
    @Log(title = "临时收费", businessType = BusinessType.INSERT)
    @PostMapping("addTemp")
    public AjaxResult addTemp(@RequestBody PayTemp payTemp)
    {
        payTemp.setState(PmsConstants.PAY_ORDER_STATE_0);
        payTemp.setCreateBy(getUsername());
        //生成支付单号
        String prefix = sysConfigService.selectConfigByKey(PmsConstants.PREFIX_PAY_TEMP_LS);
        if (!StringUtils.hasText(prefix)) {
            return AjaxResult.error("没有配置订单编号的前缀");
        }
        payTemp.setPayNo(prefix + IdUtil.getSnowflakeNextIdStr());
        return toAjax(payTempService.insertPayTemp(payTemp));
    }
    /**
     * 确认收费
     */
    @PreAuthorize("@ss.hasPermi('pay:temp:add')")
    @Log(title = "临时收费-确认收费", businessType = BusinessType.UPDATE)
    @PostMapping("confirmPay/{id}")
    public AjaxResult confirmPay(@PathVariable Long id)
    {
        synchronized (this){
            //根据ID查询订单
            PayTemp payTemp = this.payTempService.selectPayTempById(id);
            if (ObjectUtils.isEmpty(payTemp)) {
                return AjaxResult.error("订单不存在");
            }
            if(!payTemp.getState().equals(PmsConstants.PAY_ORDER_STATE_0)){
                return AjaxResult.error("订单状态不是【订单创建】状态，不能确认收费");
            }
            payTemp.setState(PmsConstants.PAY_ORDER_STATE_2);//支付成功
            payTemp.setOperateUser(getUsername());
            payTemp.setOperateTime(new Date());
            payTemp.setUpdateTime(new Date());
            payTemp.setUpdateBy(getUsername());
            return toAjax(payTempService.updatePayTemp(payTemp));
        }
    }

    /**
     * 押金退费管理
     */
    @PreAuthorize("@ss.hasPermi('pay:temp:update')")
    @Log(title = "押金管理-退费", businessType = BusinessType.UPDATE)
    @PostMapping("refundTemp")
    public AjaxResult refundTemp(@RequestBody PayTemp payTemp)
    {
        //取出退费方式
        String refundType = payTemp.getRefundType();
        String remark = payTemp.getRemark();
        synchronized (this){
            //根据ID查询订单数据
            PayTemp temp = this.payTempService.selectPayTempById(payTemp.getId());
            if (ObjectUtils.isEmpty(temp)) {
                return AjaxResult.error("当前订单号不存在");
            }
            if (!temp.getState().equals(PmsConstants.PAY_ORDER_STATE_2)) {
                return AjaxResult.error("当前订单状态不是【支付成功】状态，不能进行退费操作");
            }
            temp.setRefundType(refundType);
            temp.setRemark(remark);
            temp.setState(PmsConstants.PAY_ORDER_STATE_5);//已退费
            //设置退款人和退款时间
            temp.setRefundUser(getUsername());
            temp.setRefundTime(new Date());
            String prefix = sysConfigService.selectConfigByKey(PmsConstants.PREFIX_REFUND_TEMP_LS);
            if (!StringUtils.hasText(prefix)) {
                return AjaxResult.error("没有配置订单编号的前缀");
            }
            temp.setRefundNo(prefix+ IdUtil.getSnowflakeNextIdStr());
            return toAjax(payTempService.updatePayTemp(temp));
        }
    }

}
