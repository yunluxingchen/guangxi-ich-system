import request from '@/utils/request'

export function listInheritor(query) {
  return request({
    url: '/ich/inheritor/list',
    method: 'get',
    params: query
  })
}

export function getInheritor(inheritorId) {
  return request({
    url: '/ich/inheritor/' + inheritorId,
    method: 'get'
  })
}

export function addInheritor(data) {
  return request({
    url: '/ich/inheritor',
    method: 'post',
    data: data
  })
}

export function updateInheritor(data) {
  return request({
    url: '/ich/inheritor',
    method: 'put',
    data: data
  })
}

export function delInheritor(inheritorId) {
  return request({
    url: '/ich/inheritor/' + inheritorId,
    method: 'delete'
  })
}

export function exportInheritor(query) {
  return request({
    url: '/ich/inheritor/export',
    method: 'post',
    data: query,
    responseType: 'blob'
  })
}

export function submitInheritor(inheritorId) {
  return request({
    url: '/ich/inheritor/submit/' + inheritorId,
    method: 'put'
  })
}

export function auditInheritor(data) {
  return request({
    url: '/ich/inheritor/audit',
    method: 'put',
    data: data
  })
}

export function listPublicInheritor(query) {
  return request({
    url: '/ich/inheritor/public/list',
    method: 'get',
    params: query
  })
}

export function getPublicInheritor(inheritorId) {
  return request({
    url: '/ich/inheritor/public/detail/' + inheritorId,
    method: 'get'
  })
}
