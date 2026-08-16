import request from '@/utils/request'

export function listActivity(query) {
  return request({
    url: '/ich/activity/list',
    method: 'get',
    params: query
  })
}

export function getActivity(activityId) {
  return request({
    url: '/ich/activity/' + activityId,
    method: 'get'
  })
}

export function addActivity(data) {
  return request({
    url: '/ich/activity',
    method: 'post',
    data: data
  })
}

export function updateActivity(data) {
  return request({
    url: '/ich/activity',
    method: 'put',
    data: data
  })
}

export function delActivity(activityId) {
  return request({
    url: '/ich/activity/' + activityId,
    method: 'delete'
  })
}

export function exportActivity(query) {
  return request({
    url: '/ich/activity/export',
    method: 'post',
    data: query,
    responseType: 'blob'
  })
}

export function listPublicActivity(query) {
  return request({
    url: '/ich/activity/public/list',
    method: 'get',
    params: query
  })
}

export function getPublicActivity(activityId) {
  return request({
    url: '/ich/activity/public/detail/' + activityId,
    method: 'get'
  })
}

export function signupActivity(data) {
  return request({
    url: '/ich/activity/signup',
    method: 'post',
    data: data
  })
}

export function cancelSignup(signupId) {
  return request({
    url: '/ich/activity/signup/cancel/' + signupId,
    method: 'put'
  })
}

export function listSignup(activityId) {
  return request({
    url: '/ich/activity/signup/list/' + activityId,
    method: 'get'
  })
}

export function confirmSignup(signupId) {
  return request({
    url: '/ich/activity/signup/confirm/' + signupId,
    method: 'put'
  })
}

export function checkInSignup(signupId) {
  return request({
    url: '/ich/activity/signup/checkin/' + signupId,
    method: 'put'
  })
}
