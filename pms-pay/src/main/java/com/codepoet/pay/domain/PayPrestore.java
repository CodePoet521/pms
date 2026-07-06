package com.codepoet.pay.domain;

import com.codepoet.common.annotation.Excel;
import com.codepoet.common.core.domain.BaseEntity;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;

import java.math.BigDecimal;

/**
 * 预存对象 pay_prestore
 * 
 * @author CodePoet
 * @date 2024-01-15
 */
public class PayPrestore extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 主键 */
    private Long id;

    /** 客户ID */
    @Excel(name = "客户ID")
    private Long feeUserId;

    /** 客户姓名 */
    @Excel(name = "客户姓名")
    private String feeUserName;

    /** 发生金额 */
    @Excel(name = "发生金额")
    private BigDecimal amt;

    /** 付款方式 */
    @Excel(name = "付款方式")
    private String payType;

    /** 类型pay,refund */
    @Excel(name = "类型pay,refund")
    private String type;

    /** 订单状态 */
    @Excel(name = "订单状态")
    private String state;

    /** 支付单号 */
    @Excel(name = "支付单号")
    private String orderNo;

    public void setId(Long id) 
    {
        this.id = id;
    }

    public Long getId() 
    {
        return id;
    }
    public void setFeeUserId(Long feeUserId) 
    {
        this.feeUserId = feeUserId;
    }

    public Long getFeeUserId() 
    {
        return feeUserId;
    }
    public void setFeeUserName(String feeUserName) 
    {
        this.feeUserName = feeUserName;
    }

    public String getFeeUserName() 
    {
        return feeUserName;
    }
    public void setAmt(BigDecimal amt) 
    {
        this.amt = amt;
    }

    public BigDecimal getAmt() 
    {
        return amt;
    }
    public void setPayType(String payType) 
    {
        this.payType = payType;
    }

    public String getPayType() 
    {
        return payType;
    }
    public void setType(String type) 
    {
        this.type = type;
    }

    public String getType() 
    {
        return type;
    }
    public void setState(String state) 
    {
        this.state = state;
    }

    public String getState() 
    {
        return state;
    }
    public void setOrderNo(String orderNo) 
    {
        this.orderNo = orderNo;
    }

    public String getOrderNo() 
    {
        return orderNo;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("id", getId())
            .append("feeUserId", getFeeUserId())
            .append("feeUserName", getFeeUserName())
            .append("amt", getAmt())
            .append("payType", getPayType())
            .append("type", getType())
            .append("state", getState())
            .append("remark", getRemark())
            .append("orderNo", getOrderNo())
            .append("createTime", getCreateTime())
            .append("createBy", getCreateBy())
            .append("updateTime", getUpdateTime())
            .append("updateBy", getUpdateBy())
            .toString();
    }
}
