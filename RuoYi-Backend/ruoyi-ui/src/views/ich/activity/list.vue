<template>
  <div class="activity-list-page">
    <!-- 头部横幅 -->
    <div class="page-banner">
      <h1>非遗活动</h1>
      <p>探索广西非物质文化遗产精彩活动</p>
    </div>

    <!-- 筛选栏 -->
    <div class="filter-section">
      <div class="filter-bar">
        <el-row :gutter="16" type="flex" align="middle">
          <el-col :xs="24" :sm="8" :md="6">
            <el-select v-model="queryParams.activityType" placeholder="活动类型" clearable size="medium" style="width:100%" @change="handleQuery">
              <el-option v-for="t in typeOptions" :key="t.value" :label="t.label" :value="t.value" />
            </el-select>
          </el-col>
          <el-col :xs="24" :sm="8" :md="6">
            <el-select v-model="queryParams.timeFilter" placeholder="时间筛选" clearable size="medium" style="width:100%" @change="handleQuery">
              <el-option label="即将开始" value="upcoming" />
              <el-option label="进行中" value="ongoing" />
              <el-option label="已结束" value="ended" />
            </el-select>
          </el-col>
          <el-col :xs="24" :sm="8" :md="8">
            <el-input v-model="queryParams.activityName" placeholder="搜索活动名称..." prefix-icon="el-icon-search" clearable size="medium" @keyup.enter.native="handleQuery" @clear="handleQuery" />
          </el-col>
          <el-col :xs="24" :sm="24" :md="4">
            <el-button type="primary" icon="el-icon-search" size="medium" style="width:100%" @click="handleQuery">搜索</el-button>
          </el-col>
        </el-row>
      </div>
    </div>

    <!-- 活动列表 -->
    <div class="content-section">
      <div v-if="loading" class="loading-wrap"><i class="el-icon-loading"></i><span>加载中...</span></div>

      <div v-else-if="activityList.length === 0" class="empty-wrap">
        <el-empty description="暂无活动，敬请期待" />
      </div>

      <div v-else class="activity-grid">
        <el-card v-for="item in activityList" :key="item.activityId" shadow="hover" class="activity-card" body-style="padding: 0" @click.native="goDetail(item)">
          <div class="card-cover">
            <img :src="getImageSrc(item.coverImage)" :alt="item.activityName" @error="handleImgError" />
            <div class="card-status-badge">
              <el-tag size="mini" :type="activityStatusType(item)" effect="dark">{{ activityStatusLabel(item) }}</el-tag>
            </div>
          </div>
          <div class="card-body">
            <h3 class="card-title" :title="item.activityName">{{ item.activityName }}</h3>
            <div class="card-info">
              <div class="info-row"><i class="el-icon-date"></i> {{ formatTime(item.startTime) }} ~ {{ formatTime(item.endTime) }}</div>
              <div class="info-row"><i class="el-icon-location-outline"></i> {{ item.location || '待定' }}</div>
              <div class="info-row" v-if="item.organizer"><i class="el-icon-office-building"></i> {{ item.organizer }}</div>
            </div>
            <div class="card-footer">
              <span class="signup-info">
                <i class="el-icon-user"></i>
                {{ item.currentParticipants || 0 }}{{ item.maxParticipants > 0 ? '/' + item.maxParticipants : '' }} 人报名
              </span>
              <span class="view-count"><i class="el-icon-view"></i> {{ item.viewCount || 0 }}</span>
            </div>
          </div>
        </el-card>
      </div>

      <div class="pagination-wrap" v-show="total > 0">
        <el-pagination background :current-page.sync="queryParams.pageNum" :page-sizes="[8, 12, 16, 24]" :page-size.sync="queryParams.pageSize" layout="total, sizes, prev, pager, next, jumper" :total="total" @size-change="getList" @current-change="getList" />
      </div>
    </div>
  </div>
</template>

<script>
import { listPublicActivity } from '@/api/ich/activity'

export default {
  name: 'PublicActivityList',
  data() {
    return {
      loading: false,
      total: 0,
      activityList: [],
      defaultCover: 'https://via.placeholder.com/400x220?text=%E6%B4%BB%E5%8A%A8',
      queryParams: {
        pageNum: 1,
        pageSize: 12,
        activityName: undefined,
        activityType: undefined,
        timeFilter: undefined
      },
      typeOptions: [
        { value: '展览', label: '展览' },
        { value: '演出', label: '演出' },
        { value: '培训', label: '培训' },
        { value: '比赛', label: '比赛' },
        { value: '体验', label: '体验' },
        { value: '讲座', label: '讲座' }
      ]
    }
  },
  created() {
    this.getList()
  },
  methods: {
    getList() {
      this.loading = true
      listPublicActivity(this.queryParams).then(res => {
        this.activityList = res.rows || []
        this.total = res.total || 0
        this.loading = false
      }).catch(() => { this.loading = false })
    },
    handleQuery() {
      this.queryParams.pageNum = 1
      this.getList()
    },
    goDetail(item) {
      this.$router.push('/public/activity/view/' + item.activityId)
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
    },
    activityStatusLabel(item) {
      const now = Date.now()
      if (item.endTime && new Date(item.endTime).getTime() < now) return '已结束'
      if (item.startTime && new Date(item.startTime).getTime() > now) return '即将开始'
      return '进行中'
    },
    activityStatusType(item) {
      const now = Date.now()
      if (item.endTime && new Date(item.endTime).getTime() < now) return 'info'
      if (item.startTime && new Date(item.startTime).getTime() > now) return 'warning'
      return 'success'
    }
  }
}
</script>

<style scoped>
.activity-list-page {
  min-height: 100vh;
  background: #f5f7fa;
}

.page-banner {
  height: 200px;
  background: linear-gradient(135deg, #1a3a5c 0%, #2c6e49 100%);
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  color: #fff;
}
.page-banner h1 { font-size: 32px; font-weight: 700; margin: 0 0 8px; letter-spacing: 4px; }
.page-banner p { font-size: 16px; opacity: 0.85; margin: 0; }

.filter-section {
  max-width: 1100px;
  margin: -30px auto 0;
  padding: 0 20px;
  position: relative;
  z-index: 10;
}
.filter-bar {
  background: #fff;
  border-radius: 12px;
  padding: 20px 24px;
  box-shadow: 0 4px 20px rgba(0,0,0,0.08);
}

.content-section {
  max-width: 1100px;
  margin: 0 auto;
  padding: 32px 20px 40px;
}

.loading-wrap, .empty-wrap {
  text-align: center;
  padding: 80px 0;
  color: #909399;
}
.loading-wrap i { font-size: 32px; display: block; margin-bottom: 12px; }

.activity-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
  gap: 20px;
}

.activity-card {
  border-radius: 10px;
  overflow: hidden;
  border: none;
  cursor: pointer;
  transition: transform 0.3s, box-shadow 0.3s;
}
.activity-card:hover {
  transform: translateY(-6px);
  box-shadow: 0 12px 32px rgba(0,0,0,0.12);
}

.card-cover {
  position: relative;
  height: 180px;
  overflow: hidden;
  background: #f0f2f5;
}
.card-cover img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  transition: transform 0.4s;
}
.activity-card:hover .card-cover img { transform: scale(1.06); }
.card-status-badge { position: absolute; top: 10px; right: 10px; }

.card-body { padding: 16px; }
.card-title {
  font-size: 16px;
  font-weight: 600;
  color: #303133;
  margin: 0 0 10px;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.card-info { margin-bottom: 12px; }
.info-row {
  font-size: 13px;
  color: #606266;
  line-height: 1.8;
}
.info-row i { color: #909399; margin-right: 4px; width: 16px; display: inline-block; }

.card-footer {
  display: flex;
  justify-content: space-between;
  align-items: center;
  font-size: 12px;
  color: #909399;
  padding-top: 10px;
  border-top: 1px solid #f0f2f5;
}
.signup-info i, .view-count i { margin-right: 3px; }

.pagination-wrap { text-align: center; padding-top: 20px; }

@media (max-width: 768px) {
  .page-banner { height: 160px; }
  .page-banner h1 { font-size: 24px; }
  .activity-grid { grid-template-columns: 1fr; }
}
</style>
