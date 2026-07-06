import request from '@/utils/request'

// 统计商铺租售比例
export function statHouseState() {
  return request({
    url: 'stat/dashboard/statHouseState',
    method: 'get'
  })
}



