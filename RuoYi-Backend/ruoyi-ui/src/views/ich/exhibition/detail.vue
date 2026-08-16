<template>
  <div class="exhibition-detail" v-loading="loading">
    <!-- 面包屑导航 -->
    <div class="breadcrumb-bar">
      <div class="breadcrumb-inner">
        <el-breadcrumb separator="/">
          <el-breadcrumb-item :to="{ path: '/exhibition' }">数字展厅</el-breadcrumb-item>
          <el-breadcrumb-item>项目详情</el-breadcrumb-item>
        </el-breadcrumb>
      </div>
    </div>

    <div class="detail-wrapper" v-if="project">
      <!-- 头部信息 -->
      <div class="detail-header">
        <div class="header-left">
          <div class="cover-box">
            <img :src="getImageSrc(project.coverImage)" :alt="project.projectName" @error="handleImgError" />
          </div>
        </div>
        <div class="header-right">
          <h1 class="project-title">{{ project.projectName }}</h1>
          <div class="project-tags">
            <el-tag v-if="project.protectionLevel" :type="levelTagType(project.protectionLevel)" effect="dark" size="small">{{ levelFormat(project.protectionLevel) }}</el-tag>
            <el-tag v-if="project.projectCategory" type="primary" effect="plain" size="small">{{ categoryFormat(project.projectCategory) }}</el-tag>
            <el-tag v-if="project.ethnicGroup" effect="plain" size="small">{{ project.ethnicGroup }}</el-tag>
          </div>
          <el-descriptions :column="2" size="small" class="project-meta">
            <el-descriptions-item label="项目编号">{{ project.projectNo }}</el-descriptions-item>
            <el-descriptions-item label="批次号">{{ project.batchNo || '—' }}</el-descriptions-item>
            <el-descriptions-item label="所属地区"><i class="el-icon-location-outline"></i> {{ project.regionName }}</el-descriptions-item>
            <el-descriptions-item label="所属民族">{{ project.ethnicGroup }}</el-descriptions-item>
            <el-descriptions-item label="浏览次数"><i class="el-icon-view"></i> {{ project.viewCount || 0 }}</el-descriptions-item>
            <el-descriptions-item label="发布时间">{{ project.publishTime || project.createTime }}</el-descriptions-item>
          </el-descriptions>
          <p class="project-intro" v-if="project.projectIntro">{{ project.projectIntro }}</p>
        </div>
      </div>

      <!-- 主体内容 Tabs -->
      <el-tabs v-model="activeTab" class="detail-tabs">
        <!-- 详细介绍 -->
        <el-tab-pane label="详细介绍" name="intro">
          <div class="content-section" v-if="project.historicalOrigin">
            <h3 class="section-title">历史渊源</h3>
            <div class="section-body">{{ project.historicalOrigin }}</div>
          </div>
          <div class="content-section" v-if="project.projectContent">
            <h3 class="section-title">项目内容</h3>
            <div class="section-body rich-text" v-html="project.projectContent"></div>
          </div>
          <div class="content-section" v-if="project.inheritanceStatus">
            <h3 class="section-title">传承状况</h3>
            <div class="section-body">{{ project.inheritanceStatus }}</div>
          </div>
          <div class="content-section" v-if="project.protectionMeasures">
            <h3 class="section-title">保护措施</h3>
            <div class="section-body">{{ project.protectionMeasures }}</div>
          </div>
          <el-empty v-if="!project.historicalOrigin && !project.projectContent && !project.inheritanceStatus && !project.protectionMeasures" description="暂无详细介绍" />
        </el-tab-pane>

        <!-- 多媒体资源 -->
        <el-tab-pane :label="'多媒体资源 (' + mediaList.length + ')'" name="media">
          <div v-if="imageList.length > 0" class="media-section">
            <h4>图片 ({{ imageList.length }})</h4>
            <div class="image-gallery">
              <div v-for="img in imageList" :key="img.resourceId" class="gallery-item" @click="previewImage(img)">
                <img :src="getMediaSrc(img)" :alt="img.description || img.resourceName" @error="handleImgError" />
                <div class="gallery-name">{{ img.description || img.originalName || img.resourceName }}</div>
              </div>
            </div>
          </div>
          <div v-if="videoList.length > 0" class="media-section">
            <h4>视频 ({{ videoList.length }})</h4>
            <div class="video-gallery">
              <div v-for="vid in videoList" :key="vid.resourceId" class="video-item">
                <template v-if="isBilibiliUrl(vid.fileUrl)">
                  <iframe :src="getBilibiliEmbedUrl(vid.fileUrl)" scrolling="no" border="0" frameborder="no" framespacing="0" allowfullscreen="true" class="bilibili-player"></iframe>
                </template>
                <template v-else>
                  <video :src="getImageSrc(vid.fileUrl)" controls preload="metadata" />
                </template>
                <div class="gallery-name">{{ vid.description || vid.originalName || vid.resourceName }}</div>
              </div>
            </div>
          </div>
          <div v-if="audioList.length > 0" class="media-section">
            <h4>音频 ({{ audioList.length }})</h4>
            <div class="audio-list">
              <div v-for="aud in audioList" :key="aud.resourceId" class="audio-item">
                <i class="el-icon-headset"></i>
                <span>{{ aud.resourceName }}</span>
                <audio :src="aud.fileUrl" controls preload="metadata" />
              </div>
            </div>
          </div>
          <el-empty v-if="mediaList.length === 0" description="暂无多媒体资源" />
        </el-tab-pane>

        <!-- 传承人 -->
        <el-tab-pane :label="'相关传承人 (' + (project.inheritorList ? project.inheritorList.length : 0) + ')'" name="inheritors">
          <div v-if="project.inheritorList && project.inheritorList.length > 0" class="inheritor-grid">
            <el-card v-for="item in project.inheritorList" :key="item.inheritorId" shadow="hover" class="inheritor-card" @click.native="goInheritor(item)">
              <div class="inheritor-avatar">
                <el-avatar :size="64" :src="item.photoUrl" icon="el-icon-user" />
              </div>
              <div class="inheritor-info">
                <h4>{{ item.inheritorName }}</h4>
                <p>{{ item.ethnicGroup }} | {{ levelFormat(item.inheritorLevel) }}</p>
                <p class="inheritor-region"><i class="el-icon-location-outline"></i> {{ item.regionName }}</p>
              </div>
            </el-card>
          </div>
          <el-empty v-else description="暂无相关传承人信息" />
        </el-tab-pane>

        <!-- 评论区 -->
        <el-tab-pane label="评论区" name="comments">
          <!-- 发表评论 -->
          <div class="comment-form">
            <el-input type="textarea" v-model="commentContent" placeholder="请输入您的评论..." :rows="3" maxlength="500" show-word-limit />
            <div class="comment-form-footer">
              <el-button type="primary" size="small" icon="el-icon-s-comment" @click="handleSubmitComment" :disabled="!commentContent.trim()">发表评论</el-button>
            </div>
          </div>
          <!-- 评论列表 -->
          <div class="comment-list" v-if="commentList.length > 0">
            <div v-for="c in commentList" :key="c.commentId" class="comment-item">
              <el-avatar :size="36" icon="el-icon-user" class="comment-avatar" />
              <div class="comment-body">
                <div class="comment-meta">
                  <span class="comment-author">{{ c.commentName || '游客' }}</span>
                  <span class="comment-time">{{ c.createTime }}</span>
                </div>
                <div class="comment-text">{{ c.content }}</div>
                <div class="comment-actions">
                  <el-button type="text" size="mini" icon="el-icon-thumb" @click="handleLike(c)">{{ c.likeCount || 0 }}</el-button>
                </div>
                <!-- 子评论 -->
                <div v-if="c.children && c.children.length > 0" class="comment-replies">
                  <div v-for="reply in c.children" :key="reply.commentId" class="comment-item reply-item">
                    <el-avatar :size="28" icon="el-icon-user" class="comment-avatar" />
                    <div class="comment-body">
                      <div class="comment-meta">
                        <span class="comment-author">{{ reply.commentName || '游客' }}</span>
                        <span class="comment-time">{{ reply.createTime }}</span>
                      </div>
                      <div class="comment-text">{{ reply.content }}</div>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>
          <el-empty v-else description="暂无评论，快来抢沙发" :image-size="80" />
        </el-tab-pane>
      </el-tabs>
    </div>

    <el-empty v-if="!loading && !project" description="项目不存在或已下架">
      <el-button type="primary" @click="$router.push('/exhibition')">返回展厅</el-button>
    </el-empty>

    <!-- 图片预览 -->
    <el-dialog :visible.sync="previewVisible" width="80%" append-to-body title="图片预览" class="preview-dialog">
      <img :src="previewUrl" style="width:100%" />
    </el-dialog>
  </div>
</template>

<script>
import { getPublicProject } from '@/api/ich/project'
import { addComment, likeComment } from '@/api/ich/comment'
import request from '@/utils/request'

export default {
  name: 'ExhibitionDetail',
  data() {
    return {
      loading: true,
      project: null,
      activeTab: 'intro',
      defaultCover: 'https://via.placeholder.com/600x400?text=%E9%9D%9E%E9%81%97%E9%A1%B9%E7%9B%AE',
      commentContent: '',
      commentList: [],
      previewVisible: false,
      previewUrl: '',
      categoryMap: { '1':'民间文学','2':'传统音乐','3':'传统舞蹈','4':'传统戏剧','5':'曲艺','6':'传统体育游艺与杂技','7':'传统美术','8':'传统技艺','9':'传统医药','10':'民俗' },
      levelMap: { '1':'国家级','2':'自治区级','3':'市级','4':'县级' }
    }
  },
  computed: {
    mediaList() {
      return (this.project && this.project.mediaList) || []
    },
    imageList() {
      return this.mediaList.filter(m => m.resourceType === 'IMAGE' && !m.isCover)
    },
    videoList() {
      return this.mediaList.filter(m => m.resourceType === 'VIDEO')
    },
    audioList() {
      return this.mediaList.filter(m => m.resourceType === 'AUDIO')
    }
  },
  created() {
    const projectId = this.$route.params.projectId
    if (projectId) {
      this.loadProject(projectId)
      this.loadComments(projectId)
    } else {
      this.loading = false
    }
  },
  methods: {
    loadProject(projectId) {
      this.loading = true
      getPublicProject(projectId).then(res => {
        this.project = res.data
        this.loading = false
      }).catch(() => {
        this.project = null
        this.loading = false
      })
    },
    loadComments(projectId) {
      request({ url: '/ich/comment/tree/' + projectId, method: 'get' }).then(res => {
        this.commentList = res.data || []
      }).catch(() => {
        this.commentList = []
      })
    },
    handleSubmitComment() {
      if (!this.commentContent.trim()) return
      const data = {
        projectId: this.project.projectId,
        content: this.commentContent.trim()
      }
      addComment(data).then(() => {
        this.$message.success('评论提交成功，待审核后显示')
        this.commentContent = ''
        this.loadComments(this.project.projectId)
      }).catch(() => {
        this.$message.warning('请先登录后再评论')
      })
    },
    handleLike(comment) {
      likeComment(comment.commentId).then(() => {
        comment.likeCount = (comment.likeCount || 0) + 1
      }).catch(() => {})
    },
    getMediaSrc(media) {
      const url = media.thumbnailUrl || media.fileUrl
      return this.getImageSrc(url)
    },
    isBilibiliUrl(url) {
      return url && (url.includes('bilibili.com') || url.includes('b23.tv'))
    },
    getBilibiliEmbedUrl(url) {
      const bvMatch = url.match(/BV[a-zA-Z0-9]+/)
      if (bvMatch) {
        return 'https://player.bilibili.com/player.html?bvid=' + bvMatch[0] + '&autoplay=0'
      }
      return url
    },
    previewImage(img) {
      this.previewUrl = this.getMediaSrc(img)
      this.previewVisible = true
    },
    goInheritor(item) {
      this.$router.push({ path: '/exhibition/inheritor/' + item.inheritorId })
    },
    handleImgError(e) {
      e.target.src = this.defaultCover
    },
    getImageSrc(url) {
      if (!url) return this.defaultCover
      if (url.startsWith('http://') || url.startsWith('https://')) return url
      return process.env.VUE_APP_BASE_API + url
    },
    categoryFormat(v) { return this.categoryMap[v] || v },
    levelFormat(v) { return this.levelMap[v] || v },
    levelTagType(v) { return { '1':'danger','2':'warning','3':'','4':'info' }[v] || 'info' }
  }
}
</script>

<style scoped>
.exhibition-detail {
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

/* 头部信息 */
.detail-header {
  display: flex;
  gap: 30px;
  background: #fff;
  border-radius: 12px;
  padding: 24px;
  box-shadow: 0 2px 12px rgba(0,0,0,0.06);
  margin-bottom: 24px;
}
.header-left {
  flex: 0 0 360px;
}
.cover-box {
  border-radius: 8px;
  overflow: hidden;
  background: #f0f2f5;
  height: 240px;
}
.cover-box img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}
.header-right {
  flex: 1;
  min-width: 0;
}
.project-title {
  font-size: 24px;
  font-weight: 700;
  color: #303133;
  margin: 0 0 12px;
}
.project-tags {
  display: flex;
  gap: 8px;
  margin-bottom: 16px;
}
.project-meta {
  margin-bottom: 16px;
}
.project-intro {
  font-size: 14px;
  color: #606266;
  line-height: 1.8;
  margin: 0;
}

/* Tabs */
.detail-tabs {
  background: #fff;
  border-radius: 12px;
  padding: 20px 24px;
  box-shadow: 0 2px 12px rgba(0,0,0,0.06);
}

/* 内容区块 */
.content-section {
  margin-bottom: 28px;
}
.section-title {
  font-size: 18px;
  font-weight: 600;
  color: #303133;
  margin: 0 0 12px;
  padding-left: 12px;
  border-left: 4px solid #409eff;
}
.section-body {
  font-size: 15px;
  color: #606266;
  line-height: 1.8;
  white-space: pre-wrap;
}

/* 多媒体 */
.media-section {
  margin-bottom: 24px;
}
.media-section h4 {
  font-size: 16px;
  color: #303133;
  margin: 0 0 12px;
}
.image-gallery {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(200px, 1fr));
  gap: 12px;
}
.gallery-item {
  border-radius: 8px;
  overflow: hidden;
  background: #f0f2f5;
  cursor: pointer;
  transition: transform 0.2s;
}
.gallery-item:hover { transform: scale(1.03); }
.gallery-item img {
  width: 100%;
  height: 150px;
  object-fit: cover;
}
.gallery-name {
  padding: 6px 8px;
  font-size: 12px;
  color: #606266;
  text-align: center;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}
.video-gallery {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
  gap: 16px;
}
.video-item video {
  width: 100%;
  border-radius: 8px;
  background: #000;
}
.video-item .bilibili-player {
  width: 100%;
  height: 360px;
  border-radius: 8px;
  border: none;
}
.audio-list { display: flex; flex-direction: column; gap: 10px; }
.audio-item {
  display: flex;
  align-items: center;
  gap: 10px;
  padding: 10px 16px;
  background: #f8f9fc;
  border-radius: 8px;
}
.audio-item i { font-size: 20px; color: #409eff; }
.audio-item span { flex: 1; font-size: 14px; color: #303133; }
.audio-item audio { width: 240px; }

/* 传承人 */
.inheritor-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(260px, 1fr));
  gap: 16px;
}
.inheritor-card {
  cursor: pointer;
  transition: transform 0.2s;
}
.inheritor-card:hover { transform: translateY(-4px); }
.inheritor-card .el-card__body {
  display: flex;
  align-items: center;
  gap: 16px;
}
.inheritor-avatar { flex-shrink: 0; }
.inheritor-info h4 { margin: 0 0 4px; font-size: 16px; color: #303133; }
.inheritor-info p { margin: 0; font-size: 13px; color: #909399; }
.inheritor-region { margin-top: 4px !important; }

/* 评论 */
.comment-form { margin-bottom: 24px; }
.comment-form-footer { margin-top: 10px; text-align: right; }
.comment-list { border-top: 1px solid #ebeef5; padding-top: 16px; }
.comment-item {
  display: flex;
  gap: 12px;
  padding: 14px 0;
  border-bottom: 1px solid #f2f6fc;
}
.comment-avatar { flex-shrink: 0; }
.comment-body { flex: 1; min-width: 0; }
.comment-meta { display: flex; align-items: center; gap: 10px; margin-bottom: 6px; }
.comment-author { font-size: 14px; font-weight: 600; color: #303133; }
.comment-time { font-size: 12px; color: #c0c4cc; }
.comment-text { font-size: 14px; color: #606266; line-height: 1.6; }
.comment-actions { margin-top: 6px; }
.comment-replies { margin-top: 10px; padding-left: 10px; border-left: 2px solid #ebeef5; }
.reply-item { padding: 8px 0; }

.preview-dialog .el-dialog__body { padding: 10px; text-align: center; }

@media (max-width: 768px) {
  .detail-header { flex-direction: column; }
  .header-left { flex: none; }
  .cover-box { height: 200px; }
  .project-title { font-size: 20px; }
}
</style>
