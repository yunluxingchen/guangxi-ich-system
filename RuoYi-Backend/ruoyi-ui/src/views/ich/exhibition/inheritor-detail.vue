<template>
  <div class="inheritor-detail-page" v-loading="loading">
    <!-- 面包屑 -->
    <div class="breadcrumb-bar">
      <div class="breadcrumb-inner">
        <el-breadcrumb separator="/">
          <el-breadcrumb-item :to="{ path: '/exhibition/inheritor' }">传承人风采</el-breadcrumb-item>
          <el-breadcrumb-item>传承人详情</el-breadcrumb-item>
        </el-breadcrumb>
      </div>
    </div>

    <div class="detail-wrapper" v-if="inheritor">
      <!-- 传承人头部 -->
      <div class="profile-section">
        <div class="profile-avatar">
          <el-avatar :size="120" :src="inheritor.photoUrl" icon="el-icon-user-solid" />
        </div>
        <div class="profile-info">
          <h1>{{ inheritor.inheritorName }}</h1>
          <div class="profile-tags">
            <el-tag :type="levelTagType(inheritor.inheritorLevel)" effect="dark" size="small">{{ levelFormat(inheritor.inheritorLevel) }}</el-tag>
            <el-tag v-if="inheritor.ethnicGroup" effect="plain" size="small">{{ inheritor.ethnicGroup }}</el-tag>
          </div>
          <el-descriptions :column="2" size="small" class="profile-desc">
            <el-descriptions-item label="传承人编号">{{ inheritor.inheritorNo }}</el-descriptions-item>
            <el-descriptions-item label="性别">{{ inheritor.gender === '0' ? '男' : '女' }}</el-descriptions-item>
            <el-descriptions-item label="出生年月">{{ inheritor.birthDate || '—' }}</el-descriptions-item>
            <el-descriptions-item label="民族">{{ inheritor.ethnicGroup }}</el-descriptions-item>
            <el-descriptions-item label="学历">{{ inheritor.education || '—' }}</el-descriptions-item>
            <el-descriptions-item label="工作单位">{{ inheritor.workUnit || '—' }}</el-descriptions-item>
            <el-descriptions-item label="所在地区"><i class="el-icon-location-outline"></i> {{ inheritor.regionName }}</el-descriptions-item>
            <el-descriptions-item label="关联项目">
              <el-link v-if="inheritor.projectId" type="primary" @click="goProject(inheritor.projectId)">{{ inheritor.projectName }}</el-link>
              <span v-else>—</span>
            </el-descriptions-item>
          </el-descriptions>
        </div>
      </div>

      <!-- 详细信息 -->
      <el-row :gutter="24">
        <el-col :span="16">
          <el-card v-if="inheritor.inheritanceStory" class="detail-card">
            <div slot="header"><span class="card-title">传承经历</span></div>
            <div class="card-content">{{ inheritor.inheritanceStory }}</div>
          </el-card>

          <el-card v-if="inheritor.artSkills" class="detail-card">
            <div slot="header"><span class="card-title">技艺特点</span></div>
            <div class="card-content">{{ inheritor.artSkills }}</div>
          </el-card>

          <el-card v-if="inheritor.honors" class="detail-card">
            <div slot="header"><span class="card-title">获得荣誉</span></div>
            <div class="card-content">{{ inheritor.honors }}</div>
          </el-card>

          <!-- 多媒体资源 -->
          <el-card class="detail-card" v-if="mediaList.length > 0">
            <div slot="header"><span class="card-title">相关资料 ({{ mediaList.length }})</span></div>
            <div v-if="images.length > 0" class="media-group">
              <h4>图片</h4>
              <div class="image-grid">
                <div v-for="img in images" :key="img.resourceId" class="img-item" @click="previewImg(img)">
                  <img :src="img.thumbnailUrl || img.fileUrl" :alt="img.resourceName" />
                </div>
              </div>
            </div>
            <div v-if="videos.length > 0" class="media-group">
              <h4>视频</h4>
              <div v-for="vid in videos" :key="vid.resourceId" class="video-wrap">
                <video :src="vid.fileUrl" controls preload="metadata" />
                <p>{{ vid.resourceName }}</p>
              </div>
            </div>
          </el-card>

          <el-empty v-if="!inheritor.inheritanceStory && !inheritor.artSkills && !inheritor.honors && mediaList.length === 0" description="暂无详细资料" />
        </el-col>

        <!-- 右侧信息 -->
        <el-col :span="8">
          <el-card class="side-card" v-if="inheritor.projectName">
            <div slot="header"><span class="card-title">关联非遗项目</span></div>
            <div class="project-link-card" @click="goProject(inheritor.projectId)">
              <i class="el-icon-collection-tag"></i>
              <span>{{ inheritor.projectName }}</span>
              <i class="el-icon-arrow-right"></i>
            </div>
          </el-card>

          <el-card class="side-card">
            <div slot="header"><span class="card-title">联系方式</span></div>
            <ul class="contact-list">
              <li v-if="inheritor.phone"><i class="el-icon-phone"></i> {{ inheritor.phone }}</li>
              <li v-if="inheritor.email"><i class="el-icon-message"></i> {{ inheritor.email }}</li>
              <li v-if="inheritor.address"><i class="el-icon-location"></i> {{ inheritor.address }}</li>
              <li v-if="!inheritor.phone && !inheritor.email && !inheritor.address" style="color:#909399">未公开</li>
            </ul>
          </el-card>
        </el-col>
      </el-row>
    </div>

    <el-empty v-if="!loading && !inheritor" description="传承人信息不存在">
      <el-button type="primary" @click="$router.push('/exhibition/inheritor')">返回列表</el-button>
    </el-empty>

    <!-- 图片预览 -->
    <el-dialog :visible.sync="previewVisible" width="80%" append-to-body title="图片预览">
      <img :src="previewUrl" style="width:100%" />
    </el-dialog>
  </div>
</template>

<script>
import { getPublicInheritor } from '@/api/ich/inheritor'
import request from '@/utils/request'

export default {
  name: 'InheritorDetail',
  data() {
    return {
      loading: true,
      inheritor: null,
      mediaList: [],
      previewVisible: false,
      previewUrl: ''
    }
  },
  computed: {
    images() { return this.mediaList.filter(m => m.resourceType === 'IMAGE') },
    videos() { return this.mediaList.filter(m => m.resourceType === 'VIDEO') }
  },
  created() {
    const inheritorId = this.$route.params.inheritorId
    if (inheritorId) {
      this.loadData(inheritorId)
    } else {
      this.loading = false
    }
  },
  methods: {
    loadData(inheritorId) {
      this.loading = true
      getPublicInheritor(inheritorId).then(res => {
        this.inheritor = res.data
        this.loading = false
        this.loadMedia(inheritorId)
      }).catch(() => {
        this.inheritor = null
        this.loading = false
      })
    },
    loadMedia(inheritorId) {
      request({ url: '/ich/media/business', method: 'get', params: { businessType: 'INHERITOR', businessId: inheritorId } }).then(res => {
        this.mediaList = res.data || []
      }).catch(() => {})
    },
    previewImg(img) {
      this.previewUrl = img.fileUrl
      this.previewVisible = true
    },
    goProject(projectId) {
      if (projectId) {
        this.$router.push({ path: '/exhibition/detail/' + projectId })
      }
    },
    levelFormat(v) { return { '1':'国家级','2':'自治区级','3':'市级','4':'县级' }[v] || v },
    levelTagType(v) { return { '1':'danger','2':'warning','3':'','4':'info' }[v] || 'info' }
  }
}
</script>

<style scoped>
.inheritor-detail-page {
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

/* 头部 */
.profile-section {
  display: flex;
  gap: 30px;
  background: #fff;
  border-radius: 12px;
  padding: 30px;
  box-shadow: 0 2px 12px rgba(0,0,0,0.06);
  margin-bottom: 24px;
}
.profile-avatar {
  flex-shrink: 0;
  display: flex;
  align-items: center;
}
.profile-avatar .el-avatar {
  box-shadow: 0 4px 16px rgba(0,0,0,0.1);
}
.profile-info { flex: 1; min-width: 0; }
.profile-info h1 {
  font-size: 26px;
  font-weight: 700;
  color: #303133;
  margin: 0 0 10px;
}
.profile-tags {
  display: flex;
  gap: 8px;
  margin-bottom: 16px;
}
.profile-desc { margin-top: 8px; }

/* 内容卡片 */
.detail-card {
  border-radius: 8px;
  margin-bottom: 16px;
}
.card-title { font-size: 16px; font-weight: 600; }
.card-content {
  font-size: 15px;
  color: #606266;
  line-height: 1.8;
  white-space: pre-wrap;
}

/* 多媒体 */
.media-group { margin-bottom: 16px; }
.media-group h4 { font-size: 14px; color: #303133; margin: 0 0 8px; }
.image-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(160px, 1fr));
  gap: 10px;
}
.img-item {
  border-radius: 8px;
  overflow: hidden;
  cursor: pointer;
  height: 120px;
  background: #f0f2f5;
}
.img-item img { width: 100%; height: 100%; object-fit: cover; }
.img-item:hover { opacity: 0.85; }
.video-wrap { margin-bottom: 12px; }
.video-wrap video { width: 100%; border-radius: 8px; max-height: 400px; }
.video-wrap p { margin: 4px 0 0; font-size: 13px; color: #909399; }

/* 侧栏 */
.side-card {
  border-radius: 8px;
  margin-bottom: 16px;
}
.project-link-card {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 12px;
  background: #f8f9fc;
  border-radius: 8px;
  cursor: pointer;
  transition: background 0.2s;
}
.project-link-card:hover { background: #ecf5ff; }
.project-link-card span { flex: 1; font-size: 14px; color: #303133; }
.project-link-card .el-icon-collection-tag { color: #409eff; font-size: 18px; }
.project-link-card .el-icon-arrow-right { color: #c0c4cc; }

.contact-list {
  list-style: none;
  padding: 0;
  margin: 0;
}
.contact-list li {
  padding: 8px 0;
  font-size: 14px;
  color: #606266;
  border-bottom: 1px solid #f2f6fc;
}
.contact-list li:last-child { border-bottom: none; }
.contact-list li i { color: #409eff; margin-right: 8px; }

@media (max-width: 768px) {
  .profile-section { flex-direction: column; align-items: center; text-align: center; }
  .el-row .el-col { margin-bottom: 16px; }
}
</style>
