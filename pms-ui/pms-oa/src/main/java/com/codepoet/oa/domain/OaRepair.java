package com.codepoet.oa.domain;

import com.fasterxml.jackson.annotation.JsonFormat;
import com.codepoet.common.annotation.Excel;
import com.codepoet.common.core.domain.BaseEntity;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;

import java.math.BigDecimal;
import java.util.Date;

/**
 * 维修工单对象 oa_repair
 * 
 * @author CodePoet
 * @date 2023-11-03
 */
public class OaRepair extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 主键 */
    private Long id;

    /** 业主Id */
    @Excel(name = "业主Id")
    private Long ownerId;

    /** 报修单号 */
    @Excel(name = "报修单号")
    private String no;

    /** 报修标题 */
    @Excel(name = "报修标题")
    private String title;

    /** 报修电话 */
    @Excel(name = "报修电话")
    private String applyPhone;

    /** 报修者姓名 */
    @Excel(name = "报修者姓名")
    private String applyName;

    /** 维修对象分类 */
    @Excel(name = "维修对象分类")
    private String applyCategory;

    /** 报修的内容 */
    @Excel(name = "报修的内容")
    private String applyContent;

    /** 报修商户编号 */
    @Excel(name = "报修商户编号")
    private String applyHouse;

    /** 报修时间 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "报修时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date applyTime;

    /** 报修图片 */
    @Excel(name = "报修图片")
    private String applyImg;

    /** 预约时间 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "预约时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date appointmentTime;

    /** 受理说明 */
    @Excel(name = "受理说明")
    private String appContent;

    /** 受理时间 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "受理时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date appTime;

    /** 问题确认备注 */
    @Excel(name = "问题确认备注")
    private String confirmContent;

    /** 指派维修人员 */
    @Excel(name = "指派维修人员")
    private String repairUser;

    /** 维修人员姓名 */
    @Excel(name = "维修人员姓名")
    private String repairUserName;

    /** 维修材料费用 */
    @Excel(name = "维修材料费用")
    private BigDecimal repairMaterialsFee;

    /** 维修服务费用 */
    @Excel(name = "维修服务费用")
    private BigDecimal repairServiceFee;

    /** 修理备注 */
    @Excel(name = "修理备注")
    private String repairContent;

    /** 评价备注 */
    @Excel(name = "评价备注")
    private String ownerScoreRemark;

    /** 评价分数 */
    @Excel(name = "评价分数")
    private String ownerScore;

    /** 状态 */
    @Excel(name = "状态")
    private String repairState;

    /** 回访状态 */
    @Excel(name = "回访状态")
    private String returnState;

    /** 回访结果 */
    @Excel(name = "回访结果")
    private String returnResult;

    /** 回访意见 */
    @Excel(name = "回访意见")
    private String returnRemark;

    /** 工单结束时间 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "工单结束时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date endTime;

    /** 总耗时 */
    @Excel(name = "总耗时")
    private Long timeConsum;

    /** 优先级 */
    @Excel(name = "优先级")
    private Long priority;

    /** 数据来源 */
    @Excel(name = "数据来源")
    private String client;

    public void setId(Long id) 
    {
        this.id = id;
    }

    public Long getId() 
    {
        return id;
    }
    public void setOwnerId(Long ownerId) 
    {
        this.ownerId = ownerId;
    }

    public Long getOwnerId() 
    {
        return ownerId;
    }
    public void setNo(String no) 
    {
        this.no = no;
    }

    public String getNo() 
    {
        return no;
    }
    public void setTitle(String title) 
    {
        this.title = title;
    }

    public String getTitle() 
    {
        return title;
    }
    public void setApplyPhone(String applyPhone) 
    {
        this.applyPhone = applyPhone;
    }

    public String getApplyPhone() 
    {
        return applyPhone;
    }
    public void setApplyName(String applyName) 
    {
        this.applyName = applyName;
    }

    public String getApplyName() 
    {
        return applyName;
    }
    public void setApplyCategory(String applyCategory) 
    {
        this.applyCategory = applyCategory;
    }

    public String getApplyCategory() 
    {
        return applyCategory;
    }
    public void setApplyContent(String applyContent) 
    {
        this.applyContent = applyContent;
    }

    public String getApplyContent() 
    {
        return applyContent;
    }
    public void setApplyHouse(String applyHouse) 
    {
        this.applyHouse = applyHouse;
    }

    public String getApplyHouse() 
    {
        return applyHouse;
    }
    public void setApplyTime(Date applyTime) 
    {
        this.applyTime = applyTime;
    }

    public Date getApplyTime() 
    {
        return applyTime;
    }
    public void setApplyImg(String applyImg) 
    {
        this.applyImg = applyImg;
    }

    public String getApplyImg() 
    {
        return applyImg;
    }
    public void setAppointmentTime(Date appointmentTime) 
    {
        this.appointmentTime = appointmentTime;
    }

    public Date getAppointmentTime() 
    {
        return appointmentTime;
    }
    public void setAppContent(String appContent) 
    {
        this.appContent = appContent;
    }

    public String getAppContent() 
    {
        return appContent;
    }
    public void setAppTime(Date appTime) 
    {
        this.appTime = appTime;
    }

    public Date getAppTime() 
    {
        return appTime;
    }
    public void setConfirmContent(String confirmContent) 
    {
        this.confirmContent = confirmContent;
    }

    public String getConfirmContent() 
    {
        return confirmContent;
    }
    public void setRepairUser(String repairUser) 
    {
        this.repairUser = repairUser;
    }

    public String getRepairUser() 
    {
        return repairUser;
    }
    public void setRepairUserName(String repairUserName) 
    {
        this.repairUserName = repairUserName;
    }

    public String getRepairUserName() 
    {
        return repairUserName;
    }
    public void setRepairMaterialsFee(BigDecimal repairMaterialsFee) 
    {
        this.repairMaterialsFee = repairMaterialsFee;
    }

    public BigDecimal getRepairMaterialsFee() 
    {
        return repairMaterialsFee;
    }
    public void setRepairServiceFee(BigDecimal repairServiceFee) 
    {
        this.repairServiceFee = repairServiceFee;
    }

    public BigDecimal getRepairServiceFee() 
    {
        return repairServiceFee;
    }
    public void setRepairContent(String repairContent) 
    {
        this.repairContent = repairContent;
    }

    public String getRepairContent() 
    {
        return repairContent;
    }
    public void setOwnerScoreRemark(String ownerScoreRemark) 
    {
        this.ownerScoreRemark = ownerScoreRemark;
    }

    public String getOwnerScoreRemark() 
    {
        return ownerScoreRemark;
    }
    public void setOwnerScore(String ownerScore) 
    {
        this.ownerScore = ownerScore;
    }

    public String getOwnerScore() 
    {
        return ownerScore;
    }
    public void setRepairState(String repairState) 
    {
        this.repairState = repairState;
    }

    public String getRepairState() 
    {
        return repairState;
    }
    public void setReturnState(String returnState) 
    {
        this.returnState = returnState;
    }

    public String getReturnState() 
    {
        return returnState;
    }
    public void setReturnResult(String returnResult) 
    {
        this.returnResult = returnResult;
    }

    public String getReturnResult() 
    {
        return returnResult;
    }
    public void setReturnRemark(String returnRemark) 
    {
        this.returnRemark = returnRemark;
    }

    public String getReturnRemark() 
    {
        return returnRemark;
    }
    public void setEndTime(Date endTime) 
    {
        this.endTime = endTime;
    }

    public Date getEndTime() 
    {
        return endTime;
    }
    public void setTimeConsum(Long timeConsum) 
    {
        this.timeConsum = timeConsum;
    }

    public Long getTimeConsum() 
    {
        return timeConsum;
    }
    public void setPriority(Long priority) 
    {
        this.priority = priority;
    }

    public Long getPriority() 
    {
        return priority;
    }
    public void setClient(String client) 
    {
        this.client = client;
    }

    public String getClient() 
    {
        return client;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this, ToStringStyle.MULTI_LINE_STYLE)
            .append("id", getId())
            .append("ownerId", getOwnerId())
            .append("no", getNo())
            .append("title", getTitle())
            .append("applyPhone", getApplyPhone())
            .append("applyName", getApplyName())
            .append("applyCategory", getApplyCategory())
            .append("applyContent", getApplyContent())
            .append("applyHouse", getApplyHouse())
            .append("applyTime", getApplyTime())
            .append("applyImg", getApplyImg())
            .append("appointmentTime", getAppointmentTime())
            .append("appContent", getAppContent())
            .append("appTime", getAppTime())
            .append("confirmContent", getConfirmContent())
            .append("repairUser", getRepairUser())
            .append("repairUserName", getRepairUserName())
            .append("repairMaterialsFee", getRepairMaterialsFee())
            .append("repairServiceFee", getRepairServiceFee())
            .append("repairContent", getRepairContent())
            .append("ownerScoreRemark", getOwnerScoreRemark())
            .append("ownerScore", getOwnerScore())
            .append("repairState", getRepairState())
            .append("returnState", getReturnState())
            .append("returnResult", getReturnResult())
            .append("returnRemark", getReturnRemark())
            .append("endTime", getEndTime())
            .append("timeConsum", getTimeConsum())
            .append("priority", getPriority())
            .append("client", getClient())
            .append("remark", getRemark())
            .append("createBy", getCreateBy())
            .append("createTime", getCreateTime())
            .append("updateBy", getUpdateBy())
            .append("updateTime", getUpdateTime())
            .toString();
    }
}
