import request from '@/utils/request'

export function listSignup(query) {
  return request({
    url: '/ich/signup/list',
    method: 'get',
    params: query
  })
}

export function getSignup(signupId) {
  return request({
    url: '/ich/signup/' + signupId,
    method: 'get'
  })
}

export function addSignup(data) {
  return request({
    url: '/ich/signup',
    method: 'post',
    data: data
  })
}

export function updateSignup(data) {
  return request({
    url: '/ich/signup',
    method: 'put',
    data: data
  })
}

export function delSignup(signupId) {
  return request({
    url: '/ich/signup/' + signupId,
    method: 'delete'
  })
}

export function checkinSignup(data) {
  return request({
    url: '/ich/signup/checkin',
    method: 'put',
    data: data
  })
}
