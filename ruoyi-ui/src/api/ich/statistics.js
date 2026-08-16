import request from '@/utils/request'

// 获取统计概览
export function getStatistics() {
  return request({
    url: '/ich/statistics/overview',
    method: 'get'
  })
}

// 按地区统计
export function getByRegion() {
  return request({
    url: '/ich/statistics/byRegion',
    method: 'get'
  })
}

// 按类别统计
export function getByCategory() {
  return request({
    url: '/ich/statistics/byCategory',
    method: 'get'
  })
}

// 按年份统计
export function getByYear() {
  return request({
    url: '/ich/statistics/byYear',
    method: 'get'
  })
}

// 获取热门项目
export function getHotProjects() {
  return request({
    url: '/ich/statistics/hotProjects',
    method: 'get'
  })
}
