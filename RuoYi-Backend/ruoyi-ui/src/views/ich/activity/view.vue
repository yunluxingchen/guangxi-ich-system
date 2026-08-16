<template>
  <div class="activity-view-page" v-loading="loading">
    <!-- 面包屑 -->
    <div class="breadcrumb-bar">
      <div class="breadcrumb-inner">
        <el-breadcrumb separator="/">
          <el-breadcrumb-item :to="{ path: '/public/activity/list' }">非遗活动</el-breadcrumb-item>
          <el-breadcrumb-item>活动详情</el-breadcrumb-item>
        </el-breadcrumb>
      </div>
    </div>

    <div class="detail-wrapper" v-if="activity">
      <!-- 活动头部 -->
      <div class="activity-header">
        <div class="header-cover">
          <img :src="getImageSrc(activity.coverImage)" :alt="activity.activityName" @error="handleImgError" />
          <div class="status-overlay">
            <el-tag size="medium" :type="statusType" effect="dark">{{ statusLabel }}</el-tag>
          </div>
        </div>
        <div class="header-info">
          <h1>{{ activity.activityName }}</h1>
          <div class="info-grid">
            <div class="info-item">
              <i class="el-icon-date"></i>
              <div>
                <span class="info-label">活动时间</span>
                <span class="info-value">{{ formatTime(activity.startTime) }} — {{ formatTime(activity.endTime) }}</span>
              </div>
            </div>
            <div class="info-item">
              <i class="el-icon-location-outline"></i>
              <div>
                <span class="info-label">活动地点</span>
                <span class="info-value">{{ activity.location || '待定' }}</span>
              </div>
            </div>
            <div class="info-item">
              <i class="el-icon-office-building"></i>
              <div>
                <span class="info-label">主办单位</span>
                <span class="info-value">{{ activity.organizer || '—' }}</span>
              </div>
            </div>
            <div class="info-item">
              <i class="el-icon-phone"></i>
              <div>
                <span class="info-label">联系方式</span>
                <span class="info-value">{{ activity.contactName || '' }} {{ activity.contactPhone || '' }}</span>
              </div>
            </div>
            <div class="info-item">
              <i class="el-icon-user"></i>
              <div>
                <span class="info-label">报名情况</span>
                <span class="info-value">{{ activity.currentParticipants || 0 }}{{ activity.maxParticipants > 0 ? ' / ' + activity.maxParticipants : '' }} 人</span>
              </div>
            </div>
            <div class="info-item">
              <i class="el-icon-time"></i>
              <div>
                <span class="info-label">报名时间</span>
                <span class="info-value">{{ formatTime(activity.registrationStart) }} — {{ formatTime(activity.registrationEnd) }}</span>
              </div>
            </div>
          </div>
          <div v-if="activity.coOrganizer" class="co-organizer">协办单位：{{ activity.coOrganizer }}</div>
        </div>
      </div>

      <!-- 内容区 -->
      <el-row :gutter="24">
        <el-col :span="16">
          <el-card class="content-card">
            <div slot="header"><span class="card-header-title">活动详情</span></div>
            <div class="activity-desc" v-if="activity.activityDesc">
              <div v-html="activity.activityDesc"></div>
            </div>
            <el-empty v-else description="暂无活动详情" :image-size="60" />
          </el-card>

          <el-card class="content-card" v-if="activity.remark" style="margin-top:16px">
            <div slot="header"><span class="card-header-title">备注信息</span></div>
            <p class="remark-text">{{ activity.remark }}</p>
          </el-card>
        </el-col>

        <!-- 右侧：报名栏 -->
        <el-col :span="8">
          <el-card class="signup-card">
            <div slot="header"><span class="card-header-title">在线报名</span></div>
            <!-- 报名已满 -->
            <div v-if="isFull" class="signup-status">
              <i class="el-icon-warning-outline" style="color:#e6a23c;font-size:32px"></i>
              <p>报名已满</p>
            </div>
            <!-- 报名未开始 -->
            <div v-else-if="!registrationOpen" class="signup-status">
              <i class="el-icon-time" style="color:#909399;font-size:32px"></i>
              <p>报名尚未开始</p>
              <p class="signup-hint" v-if="activity.registrationStart">开始时间：{{ formatTime(activity.registrationStart) }}</p>
            </div>
            <!-- 报名已截止 -->
            <div v-else-if="registrationClosed" class="signup-status">
              <i class="el-icon-circle-close" style="color:#f56c6c;font-size:32px"></i>
              <p>报名已截止</p>
            </div>
            <!-- 可以报名 -->
            <div v-else>
              <el-form ref="signupForm" :model="signupForm" :rules="signupRules" label-width="80px" size="small">
                <el-form-item label="姓名" prop="signupName">
                  <el-input v-model="signupForm.signupName" placeholder="请输入姓名" />
                </el-form-item>
                <el-form-item label="联系电话" prop="signupPhone">
                  <el-input v-model="signupForm.signupPhone" placeholder="请输入电话" maxlength="11" />
                </el-form-item>
                <el-form-item label="备注">
                  <el-input type="textarea" v-model="signupForm.remark" placeholder="备注信息（选填）" :rows="2" />
                </el-form-item>
                <el-form-item>
                  <el-button type="primary" style="width:100%" :loading="signupLoading" @click="handleSignup">提交报名</el-button>
                </el-form-item>
              </el-form>
            </div>

            <el-divider v-if="activity.maxParticipants > 0" />
            <div class="progress-section" v-if="activity.maxParticipants > 0">
              <div class="progress-label">
                <span>报名进度</span>
                <span>{{ activity.currentParticipants || 0 }} / {{ activity.maxParticipants }}</span>
              </div>
              <el-progress :percentage="signupPercent" :color="signupPercent >= 100 ? '#f56c6c' : '#409eff'" :show-text="false" />
            </div>
          </el-card>

          <!-- 活动地区信息 -->
          <el-card class="extra-card" v-if="activity.regionName" style="margin-top:16px">
            <div slot="header"><span class="card-header-title">地区信息</span></div>
            <p><i class="el-icon-location"></i> {{ activity.regionName }}</p>
          </el-card>
        </el-col>
      </el-row>
    </div>

    <el-empty v-if="!loading && !activity" description="活动不存在或已下架">
      <el-button type="primary" @click="$router.push('/public/activity/list')">返回列表</el-button>
    </el-empty>
  </div>
</template>

<script>
import { getPublicActivity, signupActivity } from '@/api/ich/activity'

export default {
  name: 'PublicActivityView',
  data() {
    return {
      loading: true,
      activity: null,
      defaultCover: 'https://via.placeholder.com/800x400?text=%E6%B4%BB%E5%8A%A8',
      signupLoading: false,
      signupForm: { signupName: '', signupPhone: '', remark: '' },
      signupRules: {
        signupName: [{ required: true, message: '请输入姓名', trigger: 'blur' }],
        signupPhone: [
          { required: true, message: '请输入联系电话', trigger: 'blur' },
          { pattern: /^1[3-9]\d{9}$/, message: '请输入正确的手机号', trigger: 'blur' }
        ]
      }
    }
  },
  computed: {
    statusLabel() {
      if (!this.activity) return ''
      const now = Date.now()
      if (this.activity.endTime && new Date(this.activity.endTime).getTime() < now) return '已结束'
      if (this.activity.startTime && new Date(this.activity.startTime).getTime() > now) return '即将开始'
      return '进行中'
    },
    statusType() {
      if (!this.activity) return 'info'
      const now = Date.now()
      if (this.activity.endTime && new Date(this.activity.endTime).getTime() < now) return 'info'
      if (this.activity.startTime && new Date(this.activity.startTime).getTime() > now) return 'warning'
      return 'success'
    },
    isFull() {
      if (!this.activity || !this.activity.maxParticipants || this.activity.maxParticipants <= 0) return false
      return (this.activity.currentParticipants || 0) >= this.activity.maxParticipants
    },
    registrationOpen() {
      if (!this.activity || !this.activity.registrationStart) return true
      return new Date(this.activity.registrationStart).getTime() <= Date.now()
    },
    registrationClosed() {
      if (!this.activity || !this.activity.registrationEnd) return false
      return new Date(this.activity.registrationEnd).getTime() < Date.now()
    },
    signupPercent() {
      if (!this.activity || !this.activity.maxParticipants || this.activity.maxParticipants <= 0) return 0
      return Math.min(100, Math.round((this.activity.currentParticipants || 0) / this.activity.maxParticipants * 100))
    }
  },
  created() {
    const activityId = this.$route.params.activityId
    if (activityId) {
      this.loadActivity(activityId)
    } else {
      this.loading = false
    }
  },
  methods: {
    loadActivity(activityId) {
      this.loading = true
      getPublicActivity(activityId).then(res => {
        this.activity = res.data
        this.loading = false
      }).catch(() => {
        this.activity = null
        this.loading = false
      })
    },
    handleSignup() {
      this.$refs.signupForm.validate(valid => {
        if (!valid) return
        this.signupLoading = true
        const data = {
          activityId: this.activity.activityId,
          signupName: this.signupForm.signupName,
          signupPhone: this.signupForm.signupPhone,
          remark: this.signupForm.remark
        }
        signupActivity(data).then(() => {
          this.$message.success('报名成功！')
          this.signupForm = { signupName: '', signupPhone: '', remark: '' }
          this.$refs.signupForm.resetFields()
          this.loadActivity(this.activity.activityId)
          this.signupLoading = false
        }).catch(() => {
          this.$message.warning('报名失败，请先登录或稍后重试')
          this.signupLoading = false
        })
      })
    },
    handleImgError(e) {
      e.target.src = this.defaultCover
    },
    getImageSrc(url) {
      if (!url) return this.defaultCover
      if (url.startsWith('http://') || url.startsWith('https://')) return url
      return process.env.VUE_APP_BASE_API + url
    },
    formatTime(t) {
      if (!t) return '—'
      return t.substring(0, 16)
    }
  }
}
</script>

<style scoped>
.activity-view-page {
  min-height: 100vh;
  background: #f5f7fa;
}

.breadcrumb-bar {
  background: #fff;
  padding: 16px 0;
  border-bottom: 1px solid #ebeef5;
}
.breadcrumb-inner {
  max-width: 1100px;
  margin: 0 auto;
  padding: 0 20px;
}

.detail-wrapper {
  max-width: 1100px;
  margin: 0 auto;
  padding: 24px 20px 40px;
}

/* 活动头部 */
.activity-header {
  display: flex;
  gap: 24px;
  background: #fff;
  border-radius: 12px;
  padding: 24px;
  box-shadow: 0 2px 12px rgba(0,0,0,0.06);
  margin-bottom: 24px;
}
.header-cover {
  flex: 0 0 400px;
  height: 260px;
  border-radius: 8px;
  overflow: hidden;
  position: relative;
  background: #f0f2f5;
}
.header-cover img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}
.status-overlay {
  position: absolute;
  top: 12px;
  right: 12px;
}

.header-info {
  flex: 1;
  min-width: 0;
}
.header-info h1 {
  font-size: 24px;
  font-weight: 700;
  color: #303133;
  margin: 0 0 16px;
}

.info-grid {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 12px;
}
.info-item {
  display: flex;
  align-items: flex-start;
  gap: 10px;
}
.info-item > i {
  font-size: 18px;
  color: #409eff;
  margin-top: 2px;
}
.info-label {
  display: block;
  font-size: 12px;
  color: #909399;
}
.info-value {
  display: block;
  font-size: 14px;
  color: #303133;
}
.co-organizer {
  margin-top: 12px;
  font-size: 13px;
  color: #909399;
}

/* 内容卡片 */
.content-card { border-radius: 8px; }
.card-header-title { font-size: 16px; font-weight: 600; }
.activity-desc {
  font-size: 15px;
  color: #606266;
  line-height: 1.8;
}
.remark-text {
  font-size: 14px;
  color: #606266;
  line-height: 1.6;
  margin: 0;
}

/* 报名卡片 */
.signup-card { border-radius: 8px; }
.signup-status {
  text-align: center;
  padding: 20px 0;
}
.signup-status p {
  margin: 10px 0 0;
  font-size: 14px;
  color: #606266;
}
.signup-hint { font-size: 12px; color: #909399; }
.progress-section { margin-top: 8px; }
.progress-label {
  display: flex;
  justify-content: space-between;
  font-size: 13px;
  color: #606266;
  margin-bottom: 6px;
}

.extra-card { border-radius: 8px; }
.extra-card p { margin: 0; font-size: 14px; color: #606266; }
.extra-card p i { margin-right: 6px; color: #409eff; }

@media (max-width: 768px) {
  .activity-header { flex-direction: column; }
  .header-cover { flex: none; height: 200px; }
  .info-grid { grid-template-columns: 1fr; }
  .el-row .el-col { margin-bottom: 16px; }
}
</style>
