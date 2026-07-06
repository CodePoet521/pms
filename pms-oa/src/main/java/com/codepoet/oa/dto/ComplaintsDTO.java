package com.codepoet.oa.dto;

import lombok.Data;

@Data
public class ComplaintsDTO {
    private Long id;
    private String content;
    /**
     * 指定领单人员ID
     */
    private String assigneeUser;
    /**
     * 领单人员姓名
     */
    private String assigneeUserName;
    //客户评价分数
    private String ownerScore;
    //客户评价内容
    private String ownerScoreRemark;
    //回访结果
    private String returnResult;
    /**
     * 回访意见
     */
    private String returnRemark;
}