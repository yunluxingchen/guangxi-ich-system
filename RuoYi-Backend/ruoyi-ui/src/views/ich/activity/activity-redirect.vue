<template>
  <div class="redirect-page">
    <el-card class="redirect-card" shadow="never">
      <div class="redirect-content">
        <i class="el-icon-date icon"></i>
        <h2>非遗活动</h2>
        <p>正在跳转到非遗活动列表...</p>
        <el-button type="primary" size="medium" @click="goActivity">
          <i class="el-icon-right"></i> 浏览非遗活动
        </el-button>
      </div>
    </el-card>
  </div>
</template>

<script>
export default {
  name: 'ActivityPublicRedirect',
  created() {
    this.goActivity()
  },
  methods: {
    goActivity() {
      window.open(this.$router.resolve('/public/activity/list').href, '_blank')
    }
  }
}
</script>

<style scoped>
.redirect-page { padding: 40px; display: flex; justify-content: center; }
.redirect-card { max-width: 500px; width: 100%; }
.redirect-content { text-align: center; padding: 40px 20px; }
.redirect-content .icon { font-size: 64px; color: #e6a23c; margin-bottom: 16px; }
.redirect-content h2 { margin: 0 0 8px; color: #303133; }
.redirect-content p { color: #909399; margin-bottom: 24px; }
</style>
