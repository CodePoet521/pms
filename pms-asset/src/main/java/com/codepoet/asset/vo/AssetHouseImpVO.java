package com.codepoet.asset.vo;

import com.codepoet.common.annotation.Excel;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * 描述
 * 作者 CodePoet
 */
@Data
@AllArgsConstructor
@NoArgsConstructor
public class AssetHouseImpVO {
    @Excel(name = "商铺ID")
    private Long houseId;

    @Excel(name = "商铺名称")
    private String houseName;

    @Excel(name = "商圈地址")
    private String address;

    @Excel(name = "商圈名称")
    private String blockName;

    @Excel(name = "楼栋名称")
    private String buildingName;

    @Excel(name = "房号")
    private String code;

    @Excel(name = "楼层")
    private String floor;

}