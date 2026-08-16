import request from '@/utils/request'

export function getStatistics() {
  return request({
    url: '/ich/statistics/overview',
    method: 'get'
  })
}

export function getByRegion() {
  return request({
    url: '/ich/statistics/byRegion',
    method: 'get'
  })
}

export function getByCategory() {
  return request({
    url: '/ich/statistics/byCategory',
    method: 'get'
  })
}

export function getByYear() {
  return request({
    url: '/ich/statistics/byYear',
    method: 'get'
  })
}

export function getHotProjects() {
  return request({
    url: '/ich/statistics/hotProjects',
    method: 'get'
  })
}
