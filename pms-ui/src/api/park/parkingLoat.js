import request from '@/utils/request'

// 查询停车场列表
export function listParkingLoat(query) {
  return request({
    url: '/park/parkingLoat/list',
    method: 'get',
    params: query
  })
}

// 查询停车场详细
export function getParkingLoat(id) {
  return request({
    url: '/park/parkingLoat/' + id,
    method: 'get'
  })
}

// 查询停车场
export function getAllParkingLoat() {
  return request({
    url: '/park/parkingLoat/getAllParkingLoat',
    method: 'get'
  })
}

// 新增停车场
export function addParkingLoat(data) {
  return request({
    url: '/park/parkingLoat',
    method: 'post',
    data: data
  })
}

// 修改停车场
export function updateParkingLoat(data) {
  return request({
    url: '/park/parkingLoat',
    method: 'put',
    data: data
  })
}

// 删除停车场
export function delParkingLoat(id) {
  return request({
    url: '/park/parkingLoat/' + id,
    method: 'delete'
  })
}
