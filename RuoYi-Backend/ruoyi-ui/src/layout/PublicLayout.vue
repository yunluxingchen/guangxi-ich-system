<template>
  <div class="public-layout">
    <div class="public-navbar">
      <div class="navbar-inner">
        <div class="navbar-brand" @click="$router.push('/exhibition')">
          <i class="el-icon-s-home"></i>
          <span>广西非遗资源管理系统</span>
        </div>
        <div class="navbar-menu">
          <el-menu mode="horizontal" :default-active="activeMenu" router>
            <el-menu-item index="/exhibition">数字展厅</el-menu-item>
            <el-menu-item index="/exhibition/inheritor">传承人风采</el-menu-item>
            <el-menu-item index="/public/activity/list">非遗活动</el-menu-item>
          </el-menu>
        </div>
        <div class="navbar-right">
          <el-button v-if="!isLoggedIn" type="primary" size="small" @click="$router.push('/login')">登录</el-button>
          <el-dropdown v-else trigger="click">
            <span class="user-info">
              <el-avatar :size="28" icon="el-icon-user-solid" />
              <span>{{ nickName }}</span>
              <i class="el-icon-caret-bottom"></i>
            </span>
            <el-dropdown-menu slot="dropdown">
              <el-dropdown-item v-if="isAdmin" @click.native="$router.push('/')">
                <i class="el-icon-setting"></i> 管理后台
              </el-dropdown-item>
              <el-dropdown-item v-if="isInheritor" @click.native="$router.push('/workspace/center')">
                <i class="el-icon-s-custom"></i> 传承人工作台
              </el-dropdown-item>
              <el-dropdown-item v-if="isPublicUser" @click.native="$router.push('/myspace/profile')">
                <i class="el-icon-user"></i> 个人设置
              </el-dropdown-item>
              <el-dropdown-item @click.native="$router.push('/user/profile')">
                <i class="el-icon-edit"></i> 个人中心
              </el-dropdown-item>
              <el-dropdown-item divided @click.native="handleLogout">
                <i class="el-icon-switch-button"></i> 退出登录
              </el-dropdown-item>
            </el-dropdown-menu>
          </el-dropdown>
        </div>
      </div>
    </div>
    <div class="public-main">
      <router-view :key="key" />
    </div>
    <div class="public-footer">
      <p>广西非物质文化遗产资源管理系统 &copy; {{ new Date().getFullYear() }}</p>
    </div>
  </div>
</template>

<script>
import { getToken } from '@/utils/auth'

export default {
  name: 'PublicLayout',
  computed: {
    activeMenu() {
      const path = this.$route.path
      if (path.startsWith('/exhibition/inheritor')) return '/exhibition/inheritor'
      if (path.startsWith('/exhibition')) return '/exhibition'
      if (path.startsWith('/public/activity')) return '/public/activity/list'
      return path
    },
    isLoggedIn() {
      return !!getToken()
    },
    nickName() {
      return this.$store.getters.name || '用户'
    },
    roles() {
      return this.$store.getters.roles || []
    },
    isAdmin() {
      return this.roles.indexOf('admin') >= 0 || this.roles.indexOf('ich_admin') >= 0
    },
    isInheritor() {
      return this.roles.indexOf('ich_inheritor') >= 0
    },
    isPublicUser() {
      return this.roles.indexOf('ich_public') >= 0
    },
    key() {
      return this.$route.path
    }
  },
  methods: {
    handleLogout() {
      this.$confirm('确定退出登录吗？', '提示', { type: 'warning' }).then(() => {
        this.$store.dispatch('LogOut').then(() => {
          location.href = '/exhibition'
        })
      }).catch(() => {})
    }
  }
}
</script>

<style scoped>
.public-layout {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
}

.public-navbar {
  background: #fff;
  box-shadow: 0 1px 4px rgba(0, 0, 0, 0.08);
  position: sticky;
  top: 0;
  z-index: 1000;
}

.navbar-inner {
  max-width: 1200px;
  margin: 0 auto;
  display: flex;
  align-items: center;
  padding: 0 20px;
  height: 60px;
}

.navbar-brand {
  display: flex;
  align-items: center;
  gap: 8px;
  cursor: pointer;
  font-size: 18px;
  font-weight: 700;
  color: #303133;
  white-space: nowrap;
  margin-right: 20px;
}
.navbar-brand i {
  font-size: 22px;
  color: #409eff;
}

.navbar-menu {
  flex: 1;
}
.navbar-menu .el-menu {
  border-bottom: none;
}
.navbar-menu .el-menu-item {
  height: 60px;
  line-height: 60px;
  font-size: 15px;
}

.navbar-right {
  display: flex;
  align-items: center;
}

.user-info {
  display: flex;
  align-items: center;
  gap: 6px;
  cursor: pointer;
  font-size: 14px;
  color: #606266;
}

.public-main {
  flex: 1;
}

.public-footer {
  background: #303133;
  color: rgba(255, 255, 255, 0.6);
  text-align: center;
  padding: 20px;
  font-size: 13px;
}
.public-footer p {
  margin: 0;
}
</style>
