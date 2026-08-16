import request from '@/utils/request'

export function getRegionTree() {
  return request({
    url: '/system/region/tree',
    method: 'get'
  })
}

export function listRegion(query) {
  return request({
    url: '/system/region/list',
    method: 'get',
    params: query
  })
}

export function getRegion(regionId) {
  return request({
    url: '/system/region/' + regionId,
    method: 'get'
  })
}

export function addRegion(data) {
  return request({
    url: '/system/region',
    method: 'post',
    data: data
  })
}

export function updateRegion(data) {
  return request({
    url: '/system/region',
    method: 'put',
    data: data
  })
}

export function delRegion(regionId) {
  return request({
    url: '/system/region/' + regionId,
    method: 'delete'
  })
}
