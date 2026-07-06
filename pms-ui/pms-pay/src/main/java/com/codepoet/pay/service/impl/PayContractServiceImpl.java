package com.codepoet.pay.service.impl;

import cn.hutool.core.date.DateUtil;
import cn.hutool.core.util.IdUtil;
import com.codepoet.asset.domain.AssetHouse;
import com.codepoet.asset.mapper.AssetHouseMapper;
import com.codepoet.common.constant.PmsConstants;
import com.codepoet.common.exception.ServiceException;
import com.codepoet.common.utils.SecurityUtils;
import com.codepoet.owner.domain.OwnerUser;
import com.codepoet.owner.mapper.OwnerUserMapper;
import com.codepoet.pay.domain.PayContract;
import com.codepoet.pay.domain.PayContractFee;
import com.codepoet.pay.domain.PayFeeItem;
import com.codepoet.pay.dto.PayContractAddDTO;
import com.codepoet.pay.mapper.PayContractFeeMapper;
import com.codepoet.pay.mapper.PayContractMapper;
import com.codepoet.pay.mapper.PayFeeItemMapper;
import com.codepoet.pay.service.IPayContractService;
import com.codepoet.system.service.ISysConfigService;
import org.springframework.beans.BeanUtils;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.CollectionUtils;
import org.springframework.util.ObjectUtils;
import org.springframework.util.StringUtils;

import javax.annotation.Resource;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

/**
 * 出租出售合同Service业务层处理
 *
 * @author CodePoet
 * @date 2024-01-16
 */
@Service
public class PayContractServiceImpl implements IPayContractService {
    @Resource
    private PayContractMapper payContractMapper;

    @Resource
    private AssetHouseMapper assetHouseMapper;

    @Resource
    private PayContractFeeMapper payContractFeeMapper;

    @Resource
    private PayFeeItemMapper payFeeItemMapper;

    @Resource
    private ISysConfigService sysConfigService;

    @Resource
    private OwnerUserMapper ownerUserMapper;

    /**
     * 查询出租出售合同
     *
     * @param id 出租出售合同主键
     * @return 出租出售合同
     */
    @Override
    public PayContract selectPayContractById(Long id) {
        return payContractMapper.selectPayContractById(id);
    }

    /**
     * 查询出租出售合同列表
     *
     * @param payContract 出租出售合同
     * @return 出租出售合同
     */
    @Override
    public List<PayContract> selectPayContractList(PayContract payContract) {
        return payContractMapper.selectPayContractList(payContract);
    }

    /**
     * 新增出租出售合同
     * pay_contract 合同主表
     * pay_contract_fee  合同的收费项目表
     * asset_house   商铺表
     * owner_user 业主表 更新出租数 出售数
     *
     * @param payContractAddDTO 出租出售合同
     * @return 结果
     */
    @Override
    @Transactional
    public int insertPayContract(PayContractAddDTO payContractAddDTO) {
        Long houseId = payContractAddDTO.getHouseId();
        String contractType = payContractAddDTO.getContractType();
        Date beginDate = payContractAddDTO.getBeginDate();
        Long ownerId = payContractAddDTO.getOwnerId();
        String ownerCompany = payContractAddDTO.getOwnerCompany();
        int row = 0;
        /**
         * 1.更新商铺的状态
         */
        //1.1根据商铺ID查询商铺数据
        AssetHouse assetHouse = this.assetHouseMapper.selectAssetHouseById(houseId);
        if (ObjectUtils.isEmpty(assetHouse)) {
            throw new ServiceException("当前合同对应的商铺不存在");
        }
        if (!assetHouse.getState().equals(PmsConstants.HOUSE_TYPE_EMPTY)) {
            throw new ServiceException("当前合同对应的商铺不是【空置】状态");
        }
        if (contractType.equals(PmsConstants.PAY_CONTRACT_TYPE_RENTED)) {
            assetHouse.setState(PmsConstants.HOUSE_TYPE_RENTED);
            assetHouse.setStateEndTime(DateUtil.offsetMonth(beginDate, Integer.parseInt(payContractAddDTO.getPeriod())));
            assetHouse.setRentFee(payContractAddDTO.getRentFee());
        } else if (contractType.equals(PmsConstants.PAY_CONTRACT_TYPE_SALE)) {
            assetHouse.setState(PmsConstants.HOUSE_TYPE_SALE);
        } else {
            throw new ServiceException("合同类型不正确");
        }
        assetHouse.setOwnerId(ownerId);
        assetHouse.setStateCompany(ownerCompany);
        //1.2 更新商铺数据
        this.assetHouseMapper.updateAssetHouse(assetHouse);
        /**
         * 2.保存合同数据
         */
        //2.1创建要保存的对象
        PayContract payContract = new PayContract();
        //2.2 把payContractAddDTO里面的数据copy到payContract
        BeanUtils.copyProperties(payContractAddDTO, payContract);
        //2.3 填充数据
        String prefix = sysConfigService.selectConfigByKey(PmsConstants.PREFIX_CONTRACT_HT);
        if (!StringUtils.hasText(prefix)) {
            throw new ServiceException("合同编号的前缀没有配置");
        }
        String code = prefix + IdUtil.getSnowflakeNextIdStr();
        payContract.setCode(code);
        //2.3.1计算合同结束时间
        if (contractType.equals(PmsConstants.PAY_CONTRACT_TYPE_RENTED)) {
            //计算结束时间
            Date endDate = DateUtil.offsetMonth(beginDate, Integer.parseInt(payContract.getPeriod()));
            payContract.setEndDate(endDate);
        } else if (contractType.equals(PmsConstants.PAY_CONTRACT_TYPE_SALE)) {
            payContract.setEndDate(null);
            payContract.setPeriod(null);
        }
        //2.3.2 设置合合状态
        String username = SecurityUtils.getUsername();
        payContract.setState(PmsConstants.PAY_CONTRACT_STATE_1);
        Date createTime = new Date();
        payContract.setCreateTime(createTime);
        payContract.setCreateBy(username);
        payContract.setUpdateTime(createTime);
        payContract.setUpdateBy(username);
        row = this.payContractMapper.insertPayContract(payContract);
        /**
         * 3.保存合同的收费项数据
         */
        //3.1得到合同ID
        Long contractId = payContract.getId();
        Integer[] contractFeeIds = payContractAddDTO.getContractFeeIds();
        if (contractFeeIds != null && contractFeeIds.length > 0) {
            for (Integer contractFeeId : contractFeeIds) {
                PayContractFee payContractFee = new PayContractFee();
                payContractFee.setContractId(contractId.toString());
                payContractFee.setFeeItemId(contractFeeId.longValue());
                payContractFee.setTimes(0L);
                payContractFee.setBeginDate(payContract.getBeginDate());
                payContractFee.setNextBillDate(payContract.getBeginDate());
                if (contractType.equals(PmsConstants.PAY_CONTRACT_TYPE_RENTED)) {
                    //只要出租才计算计算结束时间
                    Date endDate = DateUtil.offsetMonth(beginDate, Integer.parseInt(payContract.getPeriod()));
                    payContractFee.setEndDate(endDate);
                }
                payContractFee.setCreateBy(username);
                payContractFee.setUpdateBy(username);
                payContractFee.setCreateTime(createTime);
                payContractFee.setUpdateTime(createTime);
                this.payContractFeeMapper.insertPayContractFee(payContractFee);
            }
        }
        /**
         * 4.更新业主的信息
         * 下面的代码有并发问题
         * 解决方案，1.可以使用数据库的行锁
         *          2.可以使用代码+数据库的乐观锁
         */
        //4.1根据业主ID查询业主信息
        OwnerUser ownerUser = this.ownerUserMapper.selectOwnerUserById(payContractAddDTO.getOwnerId());
        if (ObjectUtils.isEmpty(ownerUser)) {
            throw new ServiceException("业主信息不存在");
        }
        if (contractType.equals(PmsConstants.PAY_CONTRACT_TYPE_RENTED)) {
//            ownerUser.setRentedCount(ownerUser.getRentedCount()+1);
            this.ownerUserMapper.addRentedCount(ownerUser.getId());
        } else {
//            ownerUser.setOwnCount(ownerUser.getOwnCount()+1);
            this.ownerUserMapper.addOwnCount(ownerUser.getId());
        }
        //更新
//        this.ownerUserMapper.updateOwnerUser(ownerUser);
        return row;
    }

    /**
     * 根据商铺ID查询当前商品的所有合同信息
     *
     * @param houseId
     * @return
     */
    @Override
    public List<PayContract> queryContractsByHouseId(Long houseId) {
        PayContract payContract = new PayContract();
        payContract.setHouseId(houseId);
        return this.payContractMapper.selectPayContractList(payContract);
    }

    /**
     * 根据合同ID撤销合同
     * pay_contract  state--->2
     * asset_house  state --->empty   owner_id null state_end_time null state_company null rent_fee null
     * owner_user rentCount  ownCount  -1
     *
     * @param id
     * @return
     */
    @Override
    public int cancelContract(Long id) {
        //根据ID查询合同数据
        PayContract payContract = this.payContractMapper.selectPayContractById(id);
        if (ObjectUtils.isEmpty(payContract)) {
            throw new ServiceException("合同不存在");
        }
        if (!payContract.getState().equals(PmsConstants.PAY_CONTRACT_STATE_1)) {
            throw new ServiceException("当前合同状态不是【正常】，不能执行撤销操作");
        }
        payContract.setState(PmsConstants.PAY_CONTRACT_STATE_2);
        int row = this.payContractMapper.updatePayContract(payContract);

        //根据houseId查询商铺数据
        AssetHouse assetHouse=this.assetHouseMapper.selectAssetHouseById(payContract.getHouseId());
        assetHouse.setState(PmsConstants.HOUSE_TYPE_EMPTY);
        assetHouse.setStateEndTime(null);
        assetHouse.setOwnerId(null);
        assetHouse.setStateCompany(null);
        assetHouse.setRentFee(null);
        assetHouse.setUpdateTime(new Date());
        assetHouse.setUpdateBy(SecurityUtils.getUsername());
        this.assetHouseMapper.updateAssetHouseWithNull(assetHouse);
        //根据合同的类型去修改业主的拥有数量
        if(payContract.getContractType().equals(PmsConstants.PAY_CONTRACT_TYPE_RENTED)){
            this.ownerUserMapper.reduceRentedCount(payContract.getOwnerId());
        }else{
            this.ownerUserMapper.reduceOwnCount(payContract.getOwnerId());
        }
        return row;
    }

    /**
     * 根据商铺ID和其它条件查询合同列表
     *
     * @param id
     * @return
     */
    @Override
    public List<PayContractFee> listContractFeeItemByContractId(Long id) {
        List<PayContractFee> feeList = this.payContractFeeMapper.queryContractFeeItemByContractId(id);
        if (CollectionUtils.isEmpty(feeList)) {
            return new ArrayList<>(0);
        }
        //取出feeList里面的所有收费项目ID
        List<Long> feeItemIds = feeList.stream().map(PayContractFee::getFeeItemId).collect(Collectors.toList());
        //根据feeItemIds去pay_fee_item里面查询
        List<PayFeeItem> payFeeItems=this.payFeeItemMapper.selectPayFeeItemByIds(feeItemIds);
        //把payFeeItems 改成Map<id,PayFeeItem>
//        Map<Long,PayFeeItem> payFeeItemMap=new HashMap<>(payFeeItems.size());
//        for (PayFeeItem payFeeItem : payFeeItems) {
//            payFeeItemMap.put(payFeeItem.getId(),payFeeItem);
//        }
        Map<Long, PayFeeItem> payFeeItemMap = payFeeItems.stream().collect(Collectors.toMap(PayFeeItem::getId, payFeeItem -> payFeeItem));
        //把PayContractFee的feeItemName进行填充
        feeList.forEach(payContractFee -> {
            Long feeItemId = payContractFee.getFeeItemId();
//            String feeItemName=null;
//            for (PayFeeItem payFeeItem : payFeeItems) {
//                if(payFeeItem.getId().equals(feeItemId)){
//                    feeItemName=payFeeItem.getName();
//                }
//            }
            //根据feeItemId取payFeeItems里面的一个对象
            PayFeeItem payFeeItem = payFeeItemMap.get(feeItemId);
            payContractFee.setFeeItemName(payFeeItem.getName());
        });
        return feeList;
    }

    /**
     * 根据合同ID查询当前合同待收费的项目
     *
     * @param contractId
     * @return
     */
    @Override
    public List<PayFeeItem> getContractFeeItemsByContractId(Long contractId) {
        //根据合同ID查询合同数据
        PayContract contract = this.payContractMapper.selectPayContractById(contractId);
        if(ObjectUtils.isEmpty(contract)){
            throw new ServiceException("当前合同编号不存在");
        }
        //合同状态必须是正常的
        if(!contract.getState().equals(PmsConstants.PAY_CONTRACT_STATE_1)){
            throw new ServiceException("当前合同编号的合同状态非【正常】");
        }
        //根据合同ID查询合同的待收费收费项Id
        List<Long> feeItemIds = this.payContractFeeMapper.queryContractFeeItemIdsByContractId(contractId);
        if (CollectionUtils.isEmpty(feeItemIds)) {
            throw new ServiceException("当前合同没有收费项目");
        }
        //根据收费项目ID查询收费项目的数据
        List<PayFeeItem> payFeeItems = this.payFeeItemMapper.selectPayFeeItemByIds(feeItemIds);
        return payFeeItems;
    }

    /**
     * 根据houseId和正常的状态查询一个合同数据
     *
     * @param houseId
     * @param state   合同状态
     * @return
     */
    @Override
    public PayContract queryContractByHouseIdAndState(Long houseId, String state) {
        return this.payContractMapper.queryContractByHouseIdAndState(houseId,state);
    }


}
