import request from '@/utils/request'

// 查询车辆通行记录列表
export function listRecord(query) {
  return request({
    url: '/park/record/list',
    method: 'get',
    params: query
  })
}

// 查询车辆通行记录详细
export function getRecord(id) {
  return request({
    url: '/park/record/' + id,
    method: 'get'
  })
}

// 新增车辆通行记录
export function addRecord(data) {
  return request({
    url: '/park/record',
    method: 'post',
    data: data
  })
}

// 修改车辆通行记录
export function updateRecord(data) {
  return request({
    url: '/park/record',
    method: 'put',
    data: data
  })
}

// 删除车辆通行记录
export function delRecord(id) {
  return request({
    url: '/park/record/' + id,
    method: 'delete'
  })
}
