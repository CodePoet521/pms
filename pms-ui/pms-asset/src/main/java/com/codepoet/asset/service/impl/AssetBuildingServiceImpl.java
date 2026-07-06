package com.codepoet.asset.service.impl;

import com.codepoet.asset.domain.AssetBuilding;
import com.codepoet.asset.mapper.AssetBuildingMapper;
import com.codepoet.asset.service.IAssetBuildingService;
import com.codepoet.asset.vo.AssetBuildingVO;
import com.codepoet.common.utils.DateUtils;
import com.codepoet.common.utils.SecurityUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 楼栋管理Service业务层处理
 * 
 * @author CodePoet
 * @date 2024-01-13
 */
@Service
public class AssetBuildingServiceImpl implements IAssetBuildingService 
{
    @Autowired
    private AssetBuildingMapper assetBuildingMapper;

    /**
     * 查询楼栋管理
     * 
     * @param id 楼栋管理主键
     * @return 楼栋管理
     */
    @Override
    public AssetBuilding selectAssetBuildingById(Long id)
    {
        return assetBuildingMapper.selectAssetBuildingById(id);
    }

    /**
     * 查询楼栋管理列表
     * 
     * @param assetBuilding 楼栋管理
     * @return 楼栋管理
     */
    @Override
    public List<AssetBuildingVO> selectAssetBuildingList(AssetBuilding assetBuilding)
    {
        return assetBuildingMapper.selectAssetBuildingList(assetBuilding);
    }

    /**
     * 新增楼栋管理
     * 
     * @param assetBuilding 楼栋管理
     * @return 结果
     */
    @Override
    public int insertAssetBuilding(AssetBuilding assetBuilding)
    {
        assetBuilding.setCreateTime(DateUtils.getNowDate());
        assetBuilding.setCreateBy(SecurityUtils.getUsername());
        return assetBuildingMapper.insertAssetBuilding(assetBuilding);
    }

    /**
     * 修改楼栋管理
     * 
     * @param assetBuilding 楼栋管理
     * @return 结果
     */
    @Override
    public int updateAssetBuilding(AssetBuilding assetBuilding)
    {
        assetBuilding.setUpdateTime(DateUtils.getNowDate());
        assetBuilding.setUpdateBy(SecurityUtils.getUsername());
        return assetBuildingMapper.updateAssetBuilding(assetBuilding);
    }

    /**
     * 批量删除楼栋管理
     * 
     * @param ids 需要删除的楼栋管理主键
     * @return 结果
     */
    @Override
    public int deleteAssetBuildingByIds(Long[] ids)
    {
        return assetBuildingMapper.deleteAssetBuildingByIds(ids);
    }

    /**
     * 删除楼栋管理信息
     * 
     * @param id 楼栋管理主键
     * @return 结果
     */
    @Override
    public int deleteAssetBuildingById(Long id)
    {
        return assetBuildingMapper.deleteAssetBuildingById(id);
    }
}
