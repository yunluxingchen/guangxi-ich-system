<template>
  <div class="app-container detail-container">
    <!-- 返回按钮 -->
    <div class="back-section">
      <el-button link type="primary" @click="goBack">
        <el-icon><ArrowLeft /></el-icon>
        返回列表
      </el-button>
    </div>

    <!-- 加载状态 -->
    <div v-if="loading" class="loading-wrapper">
      <el-skeleton :rows="10" animated />
    </div>

    <!-- 项目详情内容 -->
    <template v-else>
      <!-- 项目头部信息 -->
      <div class="detail-header">
        <el-row :gutter="30">
          <el-col :xs="24" :md="10">
            <div class="cover-image-wrapper">
              <el-image 
                :src="project.coverImage || defaultImage" 
                fit="cover"
                class="cover-image"
              >
                <template #error>
                  <div class="image-placeholder">
                    <el-icon><Picture /></el-icon>
                  </div>
                </template>
              </el-image>
            </div>
          </el-col>
          <el-col :xs="24" :md="14">
            <div class="project-header-info">
              <h1 class="project-title">{{ project.projectName }}</h1>
              <div class="project-tags">
                <el-tag :type="getLevelType(project.protectionLevel)" size="large" effect="dark">
                  {{ getLevelLabel(project.protectionLevel) }}
                </el-tag>
                <el-tag type="info" size="large">{{ getCategoryLabel(project.projectCategory) }}</el-tag>
              </div>
              <div class="project-meta-list">
                <div class="meta-item">
                  <span class="meta-label">所属地区：</span>
                  <span class="meta-value">{{ project.regionName || '广西' }}</span>
                </div>
                <div class="meta-item">
                  <span class="meta-label">所属民族：</span>
                  <span class="meta-value">{{ getEthnicLabel(project.ethnicGroup) }}</span>
                </div>
                <div class="meta-item">
                  <span class="meta-label">批次号：</span>
                  <span class="meta-value">{{ project.batchNo || '-' }}</span>
                </div>
                <div class="meta-item">
                  <span class="meta-label">纹样类型：</span>
                  <span class="meta-value">{{ getPatternLabel(project.patternType) || '-' }}</span>
                </div>
                <div class="meta-item">
                  <span class="meta-label">浏览次数：</span>
                  <span class="meta-value">{{ project.viewCount || 0 }}</span>
                </div>
              </div>
            </div>
          </el-col>
        </el-row>
      </div>

      <!-- 项目内容标签页 -->
      <div class="detail-content">
        <el-tabs v-model="activeTab" type="border-card">
          <el-tab-pane label="项目简介" name="intro">
            <div class="content-section">
              <h3 class="section-title">项目简介</h3>
              <div class="section-content" v-html="project.projectContent || project.projectIntro || '暂无内容'"></div>
            </div>
          </el-tab-pane>

          <el-tab-pane label="历史渊源" name="history">
            <div class="content-section">
              <h3 class="section-title">历史渊源</h3>
              <div class="section-content">{{ project.historicalOrigin || '暂无内容' }}</div>
            </div>
          </el-tab-pane>

          <el-tab-pane label="传承状况" name="inheritance">
            <div class="content-section">
              <h3 class="section-title">传承状况</h3>
              <div class="section-content">{{ project.inheritanceStatus || '暂无内容' }}</div>
            </div>
          </el-tab-pane>

          <el-tab-pane label="保护措施" name="protection">
            <div class="content-section">
              <h3 class="section-title">保护措施</h3>
              <div class="section-content">{{ project.protectionMeasures || '暂无内容' }}</div>
            </div>
          </el-tab-pane>

          <el-tab-pane label="多媒体资源" name="media">
            <div class="content-section">
              <h3 class="section-title">多媒体资源</h3>
              <div v-if="project.mediaList && project.mediaList.length > 0" class="media-grid">
                <el-row :gutter="20">
                  <el-col 
                    v-for="media in project.mediaList" 
                    :key="media.resourceId"
                    :xs="24" 
                    :sm="12" 
                    :md="8"
                    class="media-col"
                  >
                    <div class="media-item">
                      <!-- 图片 -->
                      <template v-if="media.resourceType === 'IMAGE'">
                        <el-image 
                          :src="media.fileUrl" 
                          fit="cover"
                          class="media-image"
                          :preview-src-list="[media.fileUrl]"
                        />
                      </template>
                      <!-- 音频 -->
                      <template v-else-if="media.resourceType === 'AUDIO'">
                        <div class="audio-wrapper">
                          <el-icon class="audio-icon"><Headset /></el-icon>
                          <audio controls :src="media.fileUrl" class="audio-player"></audio>
                        </div>
                      </template>
                      <!-- 视频 -->
                      <template v-else-if="media.resourceType === 'VIDEO'">
                        <video controls class="video-player">
                          <source :src="media.fileUrl" type="video/mp4">
                          您的浏览器不支持视频播放
                        </video>
                      </template>
                      <div class="media-name">{{ media.resourceName || media.originalName }}</div>
                    </div>
                  </el-col>
                </el-row>
              </div>
              <el-empty v-else description="暂无多媒体资源" />
            </div>
          </el-tab-pane>

          <el-tab-pane label="传承人" name="inheritor">
            <div class="content-section">
              <h3 class="section-title">相关传承人</h3>
              <div v-if="project.inheritorList && project.inheritorList.length > 0">
                <el-row :gutter="20">
                  <el-col 
                    v-for="inheritor in project.inheritorList" 
                    :key="inheritor.inheritorId"
                    :xs="24" 
                    :sm="12"
                    class="inheritor-col"
                  >
                    <el-card class="inheritor-card">
                      <div class="inheritor-info">
                        <el-avatar :size="80" :src="inheritor.photoUrl" />
                        <div class="inheritor-detail">
                          <h4>{{ inheritor.inheritorName }}</h4>
                          <p>{{ inheritor.inheritorLevel }}传承人</p>
                          <p>{{ inheritor.ethnicGroup }}</p>
                        </div>
                      </div>
                    </el-card>
                  </el-col>
                </el-row>
              </div>
              <el-empty v-else description="暂无传承人信息" />
            </div>
          </el-tab-pane>

          <el-tab-pane label="评论互动" name="comment">
            <div class="content-section">
              <h3 class="section-title">评论互动</h3>
              <div class="comment-input">
                <el-input
                  v-model="commentContent"
                  type="textarea"
                  :rows="3"
                  placeholder="发表您的评论..."
                />
                <div class="comment-actions">
                  <el-button type="primary" @click="submitComment">发表评论</el-button>
                </div>
              </div>
              <div class="comment-list">
                <div v-for="comment in commentList" :key="comment.commentId" class="comment-item">
                  <div class="comment-header">
                    <el-avatar :size="40" :src="comment.commentAvatar" />
                    <div class="comment-info">
                      <span class="comment-name">{{ comment.commentName }}</span>
                      <span class="comment-time">{{ parseTime(comment.createTime) }}</span>
                    </div>
                    <el-tag v-if="comment.commentType === '1'" type="success" size="small">传承人</el-tag>
                    <el-tag v-if="comment.commentType === '2'" type="warning" size="small">管理员</el-tag>
                  </div>
                  <div class="comment-content">{{ comment.content }}</div>
                  <div class="comment-actions-bar">
                    <el-button link type="primary" size="small" @click="replyComment(comment)">
                      回复
                    </el-button>
                    <el-button link type="primary" size="small" @click="likeComment(comment)">
                      <el-icon><Pointer /></el-icon>
                      {{ comment.likeCount || 0 }}
                    </el-button>
                  </div>
                  <!-- 子评论 -->
                  <div v-if="comment.children && comment.children.length > 0" class="comment-children">
                    <div v-for="child in comment.children" :key="child.commentId" class="comment-item child">
                      <div class="comment-header">
                        <el-avatar :size="32" :src="child.commentAvatar" />
                        <div class="comment-info">
                          <span class="comment-name">{{ child.commentName }}</span>
                          <span class="reply-text">回复</span>
                          <span class="reply-name">{{ child.replyName }}</span>
                          <span class="comment-time">{{ parseTime(child.createTime) }}</span>
                        </div>
                      </div>
                      <div class="comment-content">{{ child.content }}</div>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </el-tab-pane>
        </el-tabs>
      </div>
    </template>
  </div>
</template>

<script setup name="IchProjectDetail">
import { getPublicProject } from "@/api/ich/project";
import { listComment, addComment } from "@/api/ich/comment";
import defaultImg from '@/assets/images/default-project.jpg';

const { proxy } = getCurrentInstance();
const { ich_category, ich_protection_level, ich_ethnic_group, ich_pattern_type } = proxy.useDict('ich_category', 'ich_protection_level', 'ich_ethnic_group', 'ich_pattern_type');

const route = useRoute();
const router = useRouter();

const project = ref({});
const loading = ref(false);
const defaultImage = ref(defaultImg);
const activeTab = ref('intro');
const commentContent = ref('');
const commentList = ref([]);
const replyTo = ref(null);

/** 获取项目详情 */
function getDetail() {
  const projectId = route.params.id;
  if (!projectId) {
    proxy.$modal.msgError('项目ID不能为空');
    return;
  }
  loading.value = true;
  getPublicProject(projectId).then(response => {
    project.value = response.data;
    loading.value = false;
    getCommentList();
  }).catch(() => {
    loading.value = false;
  });
}

/** 获取评论列表 */
function getCommentList() {
  const projectId = route.params.id;
  listComment({ projectId }).then(response => {
    commentList.value = response.rows;
  });
}

/** 提交评论 */
function submitComment() {
  if (!commentContent.value.trim()) {
    proxy.$modal.msgError('请输入评论内容');
    return;
  }
  const projectId = route.params.id;
  const data = {
    projectId,
    content: commentContent.value,
    parentId: replyTo.value || 0
  };
  addComment(data).then(() => {
    proxy.$modal.msgSuccess('评论成功');
    commentContent.value = '';
    replyTo.value = null;
    getCommentList();
  });
}

/** 回复评论 */
function replyComment(comment) {
  replyTo.value = comment.commentId;
  commentContent.value = `@${comment.commentName} `;
}

/** 点赞评论 */
function likeComment(comment) {
  // 实现点赞功能
  proxy.$modal.msgSuccess('点赞成功');
}

/** 返回列表 */
function goBack() {
  router.push('/exhibition/projects');
}

/** 获取保护级别标签类型 */
function getLevelType(level) {
  const typeMap = {
    '1': 'danger',
    '2': 'warning',
    '3': 'primary',
    '4': 'info'
  };
  return typeMap[level] || 'info';
}

/** 获取保护级别标签文字 */
function getLevelLabel(level) {
  const labelMap = {
    '1': '国家级',
    '2': '自治区级',
    '3': '市级',
    '4': '县级'
  };
  return labelMap[level] || '其他';
}

/** 获取类别标签文字 */
function getCategoryLabel(category) {
  if (!ich_category.value) return category;
  const dict = ich_category.value.find(item => item.value === category);
  return dict ? dict.label : category;
}

/** 获取民族标签文字 */
function getEthnicLabel(ethnic) {
  if (!ich_ethnic_group.value) return ethnic;
  const dict = ich_ethnic_group.value.find(item => item.value === ethnic);
  return dict ? dict.label : ethnic;
}

/** 获取纹样标签文字 */
function getPatternLabel(pattern) {
  if (!ich_pattern_type.value) return pattern;
  const dict = ich_pattern_type.value.find(item => item.value === pattern);
  return dict ? dict.label : pattern;
}

getDetail();
</script>

<style scoped lang="scss">
.detail-container {
  background-color: #f5f7fa;
  min-height: 100vh;
  padding: 20px;
}

.back-section {
  margin-bottom: 20px;
}

.loading-wrapper {
  background: #fff;
  padding: 40px;
  border-radius: 8px;
}

.detail-header {
  background: #fff;
  padding: 30px;
  border-radius: 8px;
  margin-bottom: 20px;
  box-shadow: 0 2px 12px 0 rgba(0,0,0,0.05);

  .cover-image-wrapper {
    border-radius: 8px;
    overflow: hidden;

    .cover-image {
      width: 100%;
      height: 350px;
      object-fit: cover;
    }

    .image-placeholder {
      width: 100%;
      height: 350px;
      display: flex;
      align-items: center;
      justify-content: center;
      background: #f0f2f5;
      color: #909399;
      font-size: 60px;
    }
  }

  .project-header-info {
    padding: 10px 0;

    .project-title {
      font-size: 28px;
      font-weight: bold;
      color: #303133;
      margin-bottom: 20px;
    }

    .project-tags {
      margin-bottom: 25px;

      .el-tag {
        margin-right: 10px;
      }
    }

    .project-meta-list {
      .meta-item {
        margin-bottom: 15px;
        font-size: 15px;

        .meta-label {
          color: #909399;
        }

        .meta-value {
          color: #303133;
          font-weight: 500;
        }
      }
    }
  }
}

.detail-content {
  background: #fff;
  border-radius: 8px;
  box-shadow: 0 2px 12px 0 rgba(0,0,0,0.05);

  .content-section {
    padding: 20px;

    .section-title {
      font-size: 18px;
      font-weight: bold;
      color: #303133;
      margin-bottom: 20px;
      padding-bottom: 10px;
      border-bottom: 2px solid #409EFF;
    }

    .section-content {
      font-size: 15px;
      line-height: 1.8;
      color: #606266;
    }
  }

  .media-grid {
    .media-col {
      margin-bottom: 20px;
    }

    .media-item {
      .media-image {
        width: 100%;
        height: 200px;
        border-radius: 8px;
        cursor: pointer;
      }

      .audio-wrapper {
        background: #f5f7fa;
        padding: 20px;
        border-radius: 8px;
        text-align: center;

        .audio-icon {
          font-size: 40px;
          color: #409EFF;
          margin-bottom: 10px;
        }

        .audio-player {
          width: 100%;
        }
      }

      .video-player {
        width: 100%;
        height: 200px;
        border-radius: 8px;
      }

      .media-name {
        margin-top: 10px;
        font-size: 13px;
        color: #606266;
        text-align: center;
        overflow: hidden;
        text-overflow: ellipsis;
        white-space: nowrap;
      }
    }
  }

  .inheritor-card {
    .inheritor-info {
      display: flex;
      align-items: center;
      gap: 15px;

      .inheritor-detail {
        h4 {
          font-size: 16px;
          font-weight: bold;
          margin-bottom: 8px;
        }

        p {
          font-size: 13px;
          color: #909399;
          margin: 4px 0;
        }
      }
    }
  }

  .comment-input {
    margin-bottom: 30px;

    .comment-actions {
      margin-top: 15px;
      text-align: right;
    }
  }

  .comment-list {
    .comment-item {
      padding: 20px 0;
      border-bottom: 1px solid #ebeef5;

      &.child {
        padding: 15px 0 15px 50px;
        background: #f5f7fa;
        border-radius: 8px;
        margin-top: 10px;
        border-bottom: none;
      }

      .comment-header {
        display: flex;
        align-items: center;
        gap: 12px;
        margin-bottom: 10px;

        .comment-info {
          flex: 1;

          .comment-name {
            font-weight: bold;
            color: #303133;
            margin-right: 10px;
          }

          .reply-text {
            color: #909399;
            margin: 0 5px;
          }

          .reply-name {
            color: #409EFF;
            margin-right: 10px;
          }

          .comment-time {
            font-size: 13px;
            color: #909399;
          }
        }
      }

      .comment-content {
        margin-left: 52px;
        font-size: 14px;
        line-height: 1.6;
        color: #606266;
      }

      .comment-actions-bar {
        margin-left: 52px;
        margin-top: 10px;
      }
    }
  }
}
</style>
