package com.codepoet.asset.vo;

import com.codepoet.asset.domain.AssetBuilding;
import com.codepoet.common.annotation.Excel;

/**
 * 描述 []
 * 作者 CodePoet
 */
public class AssetBuildingVO extends AssetBuilding {
    @Excel(name = "商圈名称")
    private String blockName;

    public String getBlockName() {
        return blockName;
    }

    public void setBlockName(String blockName) {
        this.blockName = blockName;
    }
}
