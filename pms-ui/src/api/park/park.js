import request from '@/utils/request'

// 查询停车场计费规则列表
export function listPark(query) {
  return request({
    url: '/park/park/list',
    method: 'get',
    params: query
  })
}

// 查询停车场计费规则详细
export function getPark(id) {
  return request({
    url: '/park/park/' + id,
    method: 'get'
  })
}

// 查询停车场计费规则
export function getParkRules() {
  return request({
    url: '/park/park/getParkRules',
    method: 'get'
  })
}

// 新增停车场计费规则
export function addPark(data) {
  return request({
    url: '/park/park',
    method: 'post',
    data: data
  })
}

// 修改停车场计费规则
export function updatePark(data) {
  return request({
    url: '/park/park',
    method: 'put',
    data: data
  })
}

// 删除停车场计费规则
export function delPark(id) {
  return request({
    url: '/park/park/' + id,
    method: 'delete'
  })
}
