import request from '@/utils/request'

// 查询非遗项目列表
export function listProject(query) {
  return request({
    url: '/ich/project/list',
    method: 'get',
    params: query
  })
}

// 查询非遗项目详细
export function getProject(projectId) {
  return request({
    url: '/ich/project/' + projectId,
    method: 'get'
  })
}

// 新增非遗项目
export function addProject(data) {
  return request({
    url: '/ich/project',
    method: 'post',
    data: data
  })
}

// 修改非遗项目
export function updateProject(data) {
  return request({
    url: '/ich/project',
    method: 'put',
    data: data
  })
}

// 删除非遗项目
export function delProject(projectId) {
  return request({
    url: '/ich/project/' + projectId,
    method: 'delete'
  })
}

// 导出非遗项目
export function exportProject(query) {
  return request({
    url: '/ich/project/export',
    method: 'post',
    data: query,
    responseType: 'blob'
  })
}

// 提交项目审核
export function submitProject(projectId) {
  return request({
    url: '/ich/project/submit/' + projectId,
    method: 'put'
  })
}

// 审核项目
export function auditProject(data) {
  return request({
    url: '/ich/project/audit',
    method: 'put',
    data: data
  })
}

// 获取公开项目列表
export function listPublicProject(query) {
  return request({
    url: '/ich/project/public/list',
    method: 'get',
    params: query
  })
}

// 获取公开项目详情
export function getPublicProject(projectId) {
  return request({
    url: '/ich/project/public/detail/' + projectId,
    method: 'get'
  })
}

// 获取热门项目
export function getHotProjects(limit) {
  return request({
    url: '/ich/project/hot/' + limit,
    method: 'get'
  })
}
