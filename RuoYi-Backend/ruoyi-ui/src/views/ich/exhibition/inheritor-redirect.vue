<template>
  <div class="redirect-page">
    <el-card class="redirect-card" shadow="never">
      <div class="redirect-content">
        <i class="el-icon-user icon"></i>
        <h2>传承人风采</h2>
        <p>正在跳转到传承人风采展示...</p>
        <el-button type="primary" size="medium" @click="goInheritor">
          <i class="el-icon-right"></i> 查看传承人风采
        </el-button>
      </div>
    </el-card>
  </div>
</template>

<script>
export default {
  name: 'InheritorShowcaseRedirect',
  created() {
    this.goInheritor()
  },
  methods: {
    goInheritor() {
      window.open(this.$router.resolve('/exhibition/inheritor').href, '_blank')
    }
  }
}
</script>

<style scoped>
.redirect-page { padding: 40px; display: flex; justify-content: center; }
.redirect-card { max-width: 500px; width: 100%; }
.redirect-content { text-align: center; padding: 40px 20px; }
.redirect-content .icon { font-size: 64px; color: #67c23a; margin-bottom: 16px; }
.redirect-content h2 { margin: 0 0 8px; color: #303133; }
.redirect-content p { color: #909399; margin-bottom: 24px; }
</style>
