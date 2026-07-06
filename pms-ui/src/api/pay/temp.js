import request from '@/utils/request'

// 查询临时收费列表
export function listTemp(query) {
  return request({
    url: '/pay/temp/list',
    method: 'get',
    params: query
  })
}

// 查询临时收费详细
export function getTemp(id) {
  return request({
    url: '/pay/temp/' + id,
    method: 'get'
  })
}

// 新增临时收费
export function addTemp(data) {
  return request({
    url: '/pay/temp/addTemp',
    method: 'post',
    data: data
  })
}
// 临时收费退费
export function refundTemp(data) {
  return request({
    url: '/pay/temp/refundTemp',
    method: 'post',
    data: data
  })
}
//临时收费确认收费
export function confirmPay(id) {
  return request({
    url: '/pay/temp/confirmPay/'+id,
    method: 'post'
  })
}
