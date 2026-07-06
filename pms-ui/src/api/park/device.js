import request from '@/utils/request'

// 查询匝道设备管理列表
export function listDevice(query) {
  return request({
    url: '/park/device/list',
    method: 'get',
    params: query
  })
}

// 查询匝道设备管理详细
export function getDevice(id) {
  return request({
    url: '/park/device/' + id,
    method: 'get'
  })
}

// 新增匝道设备管理
export function addDevice(data) {
  return request({
    url: '/park/device',
    method: 'post',
    data: data
  })
}

// 修改匝道设备管理
export function updateDevice(data) {
  return request({
    url: '/park/device',
    method: 'put',
    data: data
  })
}

// 删除匝道设备管理
export function delDevice(id) {
  return request({
    url: '/park/device/' + id,
    method: 'delete'
  })
}
