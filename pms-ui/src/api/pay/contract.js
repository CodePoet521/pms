import request from '@/utils/request'

//添加合同
export function addContract(data) {
  return request({
    url: '/pay/contract/addContract',
    method: 'post',
    data: data
  })
}
// 根据商铺ID查询合同列表
export function listContractByHouseId(query) {
  return request({
    url: '/pay/contract/listContractByHouseId',
    method: 'get',
    params: query
  })
}
// 根据合同ID查询合同的收费项目
export function listContractFeeItemByContractId(id) {
  return request({
    url: '/pay/contract/listContractFeeItemByContractId/'+id,
    method: 'get'
  })
}

//根据合同编号撤销合同
export function cancelContract(id){
  return request({
    url: '/pay/contract/cancelContract/'+id,
    method: 'get'
  })
}

// 查询可生成费用的合同列表
export function listBillContract(query) {
  return request({
    url: '/pay/contract/listBillContract',
    method: 'get',
    params: query
  })
}

// 根据合同编号查询当前合同所有收费项目
export function getContractFeeItemsByContractId(contractId) {
  return request({
    url: '/pay/contract/getContractFeeItemsByContractId/'+contractId,
    method: 'get'
  })
}



