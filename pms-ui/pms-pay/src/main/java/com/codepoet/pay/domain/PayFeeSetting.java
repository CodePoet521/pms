package com.codepoet.pay.domain;

import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.codepoet.common.annotation.Excel;
import com.codepoet.common.core.domain.BaseEntity;

/**
 * 默认收费项对象 pay_fee_setting
 * 
 * @author CodePoet
 * @date 2024-01-16
 */
public class PayFeeSetting extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 收费项ID */
    private Long feeItemId;

    /** 出租还是出售默认项(rented/sale) */
    private String type;

    public void setFeeItemId(Long feeItemId) 
    {
        this.feeItemId = feeItemId;
    }

    public Long getFeeItemId() 
    {
        return feeItemId;
    }
    public void setType(String type) 
    {
        this.type = type;
    }

    public String getType() 
    {
        return type;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("feeItemId", getFeeItemId())
            .append("type", getType())
            .toString();
    }
}
