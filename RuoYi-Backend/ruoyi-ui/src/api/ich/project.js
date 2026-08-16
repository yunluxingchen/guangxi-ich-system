import request from '@/utils/request'

export function listProject(query) {
  return request({
    url: '/ich/project/list',
    method: 'get',
    params: query
  })
}

export function getProject(projectId) {
  return request({
    url: '/ich/project/' + projectId,
    method: 'get'
  })
}

export function addProject(data) {
  return request({
    url: '/ich/project',
    method: 'post',
    data: data
  })
}

export function updateProject(data) {
  return request({
    url: '/ich/project',
    method: 'put',
    data: data
  })
}

export function delProject(projectId) {
  return request({
    url: '/ich/project/' + projectId,
    method: 'delete'
  })
}

export function exportProject(query) {
  return request({
    url: '/ich/project/export',
    method: 'post',
    data: query,
    responseType: 'blob'
  })
}

export function submitProject(projectId) {
  return request({
    url: '/ich/project/submit/' + projectId,
    method: 'put'
  })
}

export function auditProject(data) {
  return request({
    url: '/ich/project/audit',
    method: 'put',
    data: data
  })
}

export function listPublicProject(query) {
  return request({
    url: '/ich/project/public/list',
    method: 'get',
    params: query
  })
}

export function getPublicProject(projectId) {
  return request({
    url: '/ich/project/public/detail/' + projectId,
    method: 'get'
  })
}
