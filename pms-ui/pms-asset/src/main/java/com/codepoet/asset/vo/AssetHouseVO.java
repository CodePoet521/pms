package com.codepoet.asset.vo;

import com.codepoet.asset.domain.AssetHouse;
import com.codepoet.common.annotation.Excel;

/**
 * 描述 []
 * 作者 CodePoet
 */
public class AssetHouseVO extends AssetHouse {

    /** 商圈编号 */
    @Excel(name = "商圈名称")
    private String blockName;

    /** 楼栋编号 */
    @Excel(name = "楼栋名称")
    private String buildingName;

    public String getBlockName() {
        return blockName;
    }

    public void setBlockName(String blockName) {
        this.blockName = blockName;
    }

    public String getBuildingName() {
        return buildingName;
    }

    public void setBuildingName(String buildingName) {
        this.buildingName = buildingName;
    }
}
