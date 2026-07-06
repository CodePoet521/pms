package com.codepoet.oa.dto;

import lombok.Data;

import java.math.BigDecimal;

@Data
public class OaRepairDTO {
    private String content;
    private Long id; //报修单的ID
    private Long repairUser;//维修人员的ID
    private String repairUserName;//维修人员的姓名

    private BigDecimal repairMaterialsFee;//维修的材料费用
    private BigDecimal repairServiceFee;//维修的服务费用

    private String ownerScore;//客户评价分数
    private String ownerScoreRemark;//客户评价备注

    private String returnResult;//物业回访评价分数
    private String returnRemark;//物业回访评价备注
}