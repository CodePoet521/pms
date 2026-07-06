package com.codepoet.park.domain;

import com.codepoet.common.annotation.Excel;
import com.codepoet.common.core.domain.BaseEntity;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;

import java.math.BigDecimal;

/**
 * 停车场计费规则对象 park_charging_rules
 *
 * @author CodePoet
 * @date 2023-03-08
 */
public class ParkChargingRules extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** id */
    private Long id;

    /** 规则名 */
    @Excel(name = "规则名")
    private String name;

    /** 免费分钟 */
    @Excel(name = "免费分钟")
    private Long freeMin;

    /** 首段收费时间 */
    @Excel(name = "首段收费时间")
    private Long firstMin;

    /** 首段收费金额 */
    @Excel(name = "首段收费金额")
    private BigDecimal firstMoney;

    /** 超过首段间隔时间 */
    @Excel(name = "超过首段间隔时间")
    private Long afterStepMin;

    /** 超过首段收费金额 */
    @Excel(name = "超过首段收费金额")
    private BigDecimal afterStepMoney;

    /** 尾段开始时间 */
    @Excel(name = "尾段开始时间")
    private Long lastMin;

    /** 尾段间隔时间 */
    @Excel(name = "尾段间隔时间")
    private Long lastStepMin;

    /** 尾段间隔收费 */
    @Excel(name = "尾段间隔收费")
    private BigDecimal lastStepMoney;

    /** 24小时收费上限 */
    @Excel(name = "24小时收费上限")
    private BigDecimal maxMoney;

    public void setId(Long id)
    {
        this.id = id;
    }

    public Long getId()
    {
        return id;
    }
    public void setName(String name)
    {
        this.name = name;
    }

    public String getName()
    {
        return name;
    }
    public void setFreeMin(Long freeMin)
    {
        this.freeMin = freeMin;
    }

    public Long getFreeMin()
    {
        return freeMin;
    }
    public void setFirstMin(Long firstMin)
    {
        this.firstMin = firstMin;
    }

    public Long getFirstMin()
    {
        return firstMin;
    }
    public void setFirstMoney(BigDecimal firstMoney)
    {
        this.firstMoney = firstMoney;
    }

    public BigDecimal getFirstMoney()
    {
        return firstMoney;
    }
    public void setAfterStepMin(Long afterStepMin)
    {
        this.afterStepMin = afterStepMin;
    }

    public Long getAfterStepMin()
    {
        return afterStepMin;
    }
    public void setAfterStepMoney(BigDecimal afterStepMoney)
    {
        this.afterStepMoney = afterStepMoney;
    }

    public BigDecimal getAfterStepMoney()
    {
        return afterStepMoney;
    }
    public void setLastMin(Long lastMin)
    {
        this.lastMin = lastMin;
    }

    public Long getLastMin()
    {
        return lastMin;
    }
    public void setLastStepMin(Long lastStepMin)
    {
        this.lastStepMin = lastStepMin;
    }

    public Long getLastStepMin()
    {
        return lastStepMin;
    }
    public void setLastStepMoney(BigDecimal lastStepMoney)
    {
        this.lastStepMoney = lastStepMoney;
    }

    public BigDecimal getLastStepMoney()
    {
        return lastStepMoney;
    }
    public void setMaxMoney(BigDecimal maxMoney)
    {
        this.maxMoney = maxMoney;
    }

    public BigDecimal getMaxMoney()
    {
        return maxMoney;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this, ToStringStyle.MULTI_LINE_STYLE)
            .append("id", getId())
            .append("name", getName())
            .append("freeMin", getFreeMin())
            .append("firstMin", getFirstMin())
            .append("firstMoney", getFirstMoney())
            .append("afterStepMin", getAfterStepMin())
            .append("afterStepMoney", getAfterStepMoney())
            .append("lastMin", getLastMin())
            .append("lastStepMin", getLastStepMin())
            .append("lastStepMoney", getLastStepMoney())
            .append("maxMoney", getMaxMoney())
            .append("createBy", getCreateBy())
            .append("createTime", getCreateTime())
            .append("updateBy", getUpdateBy())
            .append("updateTime", getUpdateTime())
            .toString();
    }
}
