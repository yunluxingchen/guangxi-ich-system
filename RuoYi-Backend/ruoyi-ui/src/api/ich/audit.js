import request from '@/utils/request'

export function listAuditRecord(query) {
  return request({
    url: '/ich/audit/list',
    method: 'get',
    params: query
  })
}

export function getAuditRecord(recordId) {
  return request({
    url: '/ich/audit/' + recordId,
    method: 'get'
  })
}

export function delAuditRecord(recordId) {
  return request({
    url: '/ich/audit/' + recordId,
    method: 'delete'
  })
}
