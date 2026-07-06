package com.codepoet.pay.domain;

import java.math.BigDecimal;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.codepoet.common.annotation.Excel;
import com.codepoet.common.core.domain.BaseEntity;

/**
 * 预存款余额账户对象 pay_prestore_account
 * 
 * @author CodePoet
 * @date 2024-01-15
 */
public class PayPrestoreAccount extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 主键 */
    private Long id;

    /** 业主ID */
    @Excel(name = "业主ID")
    private Long feeUserId;

    /** 业主名称 */
    @Excel(name = "业主名称")
    private String feeUserName;

    /** 总金额 */
    @Excel(name = "总金额")
    private BigDecimal amt;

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

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("id", getId())
            .append("feeUserId", getFeeUserId())
            .append("feeUserName", getFeeUserName())
            .append("amt", getAmt())
            .append("createTime", getCreateTime())
            .append("createBy", getCreateBy())
            .append("updateTime", getUpdateTime())
            .append("updateBy", getUpdateBy())
            .toString();
    }
}
