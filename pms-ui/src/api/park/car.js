import request from '@/utils/request'

// 查询场内车辆列表
export function listCar(query) {
  return request({
    url: '/park/car/list',
    method: 'get',
    params: query
  })
}

// 查询场内车辆详细
export function getCar(id) {
  return request({
    url: '/park/car/' + id,
    method: 'get'
  })
}

// 新增场内车辆
export function addCar(data) {
  return request({
    url: '/park/car',
    method: 'post',
    data: data
  })
}

// 修改场内车辆
export function updateCar(data) {
  return request({
    url: '/park/car',
    method: 'put',
    data: data
  })
}

// 删除场内车辆
export function delCar(id) {
  return request({
    url: '/park/car/' + id,
    method: 'delete'
  })
}
