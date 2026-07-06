package com.codepoet.park.domain;

import com.codepoet.common.annotation.Excel;
import com.codepoet.common.core.domain.BaseEntity;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;

/**
 * 停车场对象 park
 * 
 * @author CodePoet
 * @date 2023-03-08
 */
public class Park extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** $column.columnComment */
    private Long id;

    /** 停车场名字 */
    @Excel(name = "停车场名字")
    private String name;

    /** 停车场照片 */
    @Excel(name = "停车场照片")
    private String image;

    /** 开始营业时间 */
    @Excel(name = "开始营业时间")
    private String startBusinessHours;

    /** 结束营业时间 */
    @Excel(name = "结束营业时间")
    private String endBusinessHours;

    /** 车位数 */
    @Excel(name = "车位数")
    private String parkingSpaceNumber;

    /** 已用车位数 */
    @Excel(name = "已用车位数")
    private String usedParkingSpaceNumber;

    /** 停车场地址 */
    @Excel(name = "停车场地址")
    private String address;

    /** 手机 */
    @Excel(name = "手机")
    private String phone;

    /** 状态 */
    @Excel(name = "状态")
    private String status;

    /** 收费规则 */
    @Excel(name = "收费规则")
    private String ruleId;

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
    public void setImage(String image) 
    {
        this.image = image;
    }

    public String getImage() 
    {
        return image;
    }
    public void setStartBusinessHours(String startBusinessHours) 
    {
        this.startBusinessHours = startBusinessHours;
    }

    public String getStartBusinessHours() 
    {
        return startBusinessHours;
    }
    public void setEndBusinessHours(String endBusinessHours) 
    {
        this.endBusinessHours = endBusinessHours;
    }

    public String getEndBusinessHours() 
    {
        return endBusinessHours;
    }
    public void setParkingSpaceNumber(String parkingSpaceNumber) 
    {
        this.parkingSpaceNumber = parkingSpaceNumber;
    }

    public String getParkingSpaceNumber() 
    {
        return parkingSpaceNumber;
    }
    public void setUsedParkingSpaceNumber(String usedParkingSpaceNumber) 
    {
        this.usedParkingSpaceNumber = usedParkingSpaceNumber;
    }

    public String getUsedParkingSpaceNumber() 
    {
        return usedParkingSpaceNumber;
    }
    public void setAddress(String address) 
    {
        this.address = address;
    }

    public String getAddress() 
    {
        return address;
    }
    public void setPhone(String phone) 
    {
        this.phone = phone;
    }

    public String getPhone() 
    {
        return phone;
    }
    public void setStatus(String status) 
    {
        this.status = status;
    }

    public String getStatus() 
    {
        return status;
    }
    public void setRuleId(String ruleId) 
    {
        this.ruleId = ruleId;
    }

    public String getRuleId() 
    {
        return ruleId;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this, ToStringStyle.MULTI_LINE_STYLE)
            .append("id", getId())
            .append("name", getName())
            .append("image", getImage())
            .append("startBusinessHours", getStartBusinessHours())
            .append("endBusinessHours", getEndBusinessHours())
            .append("parkingSpaceNumber", getParkingSpaceNumber())
            .append("usedParkingSpaceNumber", getUsedParkingSpaceNumber())
            .append("address", getAddress())
            .append("phone", getPhone())
            .append("status", getStatus())
            .append("ruleId", getRuleId())
            .append("createBy", getCreateBy())
            .append("createTime", getCreateTime())
            .append("updateBy", getUpdateBy())
            .append("updateTime", getUpdateTime())
            .toString();
    }
}
