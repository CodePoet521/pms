package com.codepoet.asset.service;

import com.codepoet.asset.domain.AssetHouse;
import com.codepoet.asset.vo.AssetHouseImpVO;
import com.codepoet.asset.vo.AssetHouseVO;

import java.util.List;

/**
 * 商铺管理Service接口
 * 
 * @author CodePoet
 * @date 2024-01-13
 */
public interface IAssetHouseService 
{
    /**
     * 查询商铺管理
     * 
     * @param id 商铺管理主键
     * @return 商铺管理
     */
    public AssetHouse selectAssetHouseById(Long id);

    /**
     * 查询商铺管理列表
     * 
     * @param assetHouse 商铺管理
     * @return 商铺管理集合
     */
    public List<AssetHouseVO> selectAssetHouseList(AssetHouse assetHouse);

    /**
     * 新增商铺管理
     * 
     * @param assetHouse 商铺管理
     * @return 结果
     */
    public int insertAssetHouse(AssetHouse assetHouse);

    /**
     * 修改商铺管理
     * 
     * @param assetHouse 商铺管理
     * @return 结果
     */
    public int updateAssetHouse(AssetHouse assetHouse);

    /**
     * 批量删除商铺管理
     * 
     * @param ids 需要删除的商铺管理主键集合
     * @return 结果
     */
    public int deleteAssetHouseByIds(Long[] ids);

    /**
     * 删除商铺管理信息
     * 
     * @param id 商铺管理主键
     * @return 结果
     */
    public int deleteAssetHouseById(Long id);

    /**
     * 根据商铺ID查询商铺信息
     * @param id
     * @return
     */
    AssetHouseImpVO queryAllResourceByHouseId(Long id);
}
