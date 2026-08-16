import router from './router'
import store from './store'
import { Message } from 'element-ui'
import NProgress from 'nprogress'
import 'nprogress/nprogress.css'
import { getToken } from '@/utils/auth'
import { isRelogin } from '@/utils/request'

NProgress.configure({ showSpinner: false })

const whiteList = ['/login', '/register']

const publicPrefixes = ['/exhibition', '/public/activity/list', '/public/activity/view']

function isPublicPath(path) {
  return publicPrefixes.some(prefix => path === prefix || path.startsWith(prefix + '/'))
}

function getRoleHomePage(roles) {
  if (!roles || roles.length === 0) return '/'
  if (roles.indexOf('admin') >= 0 || roles.indexOf('ich_admin') >= 0) return '/'
  if (roles.indexOf('ich_inheritor') >= 0) return '/workspace/center'
  if (roles.indexOf('ich_public') >= 0) return '/exhibition'
  return '/'
}

function isAdminPage(path) {
  return !isPublicPath(path)
    && whiteList.indexOf(path) === -1
    && path !== '/login'
    && path !== '/register'
}

router.beforeEach((to, from, next) => {
  NProgress.start()
  if (getToken()) {
    to.meta.title && store.dispatch('settings/setTitle', to.meta.title)
    if (to.path === '/login') {
      const homePage = getRoleHomePage(store.getters.roles)
      next({ path: homePage })
      NProgress.done()
    } else if (whiteList.indexOf(to.path) !== -1 || isPublicPath(to.path)) {
      next()
    } else {
      if (store.getters.roles.length === 0) {
        isRelogin.show = true
        store.dispatch('GetInfo').then(res => {
          isRelogin.show = false
          store.dispatch('GenerateRoutes').then(accessRoutes => {
            router.addRoutes(accessRoutes)

            const roles = res.roles || []
            const homePage = getRoleHomePage(roles)
            if (homePage !== '/' && isAdminPage(to.path)) {
              next({ path: homePage, replace: true })
              return
            }
            next({ ...to, replace: true })
          })
        }).catch(err => {
            store.dispatch('LogOut').then(() => {
              Message.error(err)
              next({ path: '/' })
            })
          })
      } else {
        const roles = store.getters.roles
        const homePage = getRoleHomePage(roles)
        if (homePage !== '/' && (to.path === '/' || to.path === '/index')) {
          next({ path: homePage, replace: true })
          return
        }
        next()
      }
    }
  } else {
    if (whiteList.indexOf(to.path) !== -1 || isPublicPath(to.path)) {
      next()
    } else {
      next(`/login?redirect=${encodeURIComponent(to.fullPath)}`)
      NProgress.done()
    }
  }
})

router.afterEach(() => {
  NProgress.done()
})
