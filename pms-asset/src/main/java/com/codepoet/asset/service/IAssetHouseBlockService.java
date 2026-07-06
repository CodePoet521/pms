package com.codepoet.asset.service;

import com.codepoet.asset.domain.AssetHouseBlock;

import java.util.List;

/**
 * 商圈管理Service接口
 * 
 * @author CodePoet
 * @date 2024-01-13
 */
public interface IAssetHouseBlockService 
{
    /**
     * 查询商圈管理
     * 
     * @param id 商圈管理主键
     * @return 商圈管理
     */
    public AssetHouseBlock selectAssetHouseBlockById(Long id);

    /**
     * 查询商圈管理列表
     * 
     * @param assetHouseBlock 商圈管理
     * @return 商圈管理集合
     */
    public List<AssetHouseBlock> selectAssetHouseBlockList(AssetHouseBlock assetHouseBlock);

    /**
     * 新增商圈管理
     * 
     * @param assetHouseBlock 商圈管理
     * @return 结果
     */
    public int insertAssetHouseBlock(AssetHouseBlock assetHouseBlock);

    /**
     * 修改商圈管理
     * 
     * @param assetHouseBlock 商圈管理
     * @return 结果
     */
    public int updateAssetHouseBlock(AssetHouseBlock assetHouseBlock);

    /**
     * 批量删除商圈管理
     * 
     * @param ids 需要删除的商圈管理主键集合
     * @return 结果
     */
    public int deleteAssetHouseBlockByIds(Long[] ids);

    /**
     * 删除商圈管理信息
     * 
     * @param id 商圈管理主键
     * @return 结果
     */
    public int deleteAssetHouseBlockById(Long id);
}
