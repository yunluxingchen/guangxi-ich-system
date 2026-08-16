<template>
  <div class="app-container exhibition-container">
    <!-- 顶部Banner -->
    <div class="exhibition-banner">
      <div class="banner-content">
        <h1 class="banner-title">广西非物质文化遗产数字展厅</h1>
        <p class="banner-desc">探索广西壮族文化的瑰宝，感受千年传承的魅力</p>
      </div>
    </div>

    <!-- 搜索和筛选区 -->
    <div class="filter-section">
      <el-row :gutter="20">
        <el-col :xs="24" :sm="12" :md="8" :lg="6">
          <el-input
            v-model="queryParams.projectName"
            placeholder="搜索项目名称"
            clearable
            @keyup.enter="handleQuery"
          >
            <template #prefix>
              <el-icon><Search /></el-icon>
            </template>
          </el-input>
        </el-col>
        <el-col :xs="24" :sm="12" :md="8" :lg="6">
          <el-select v-model="queryParams.projectCategory" placeholder="非遗类别" clearable @change="handleQuery">
            <el-option
              v-for="dict in ich_category"
              :key="dict.value"
              :label="dict.label"
              :value="dict.value"
            />
          </el-select>
        </el-col>
        <el-col :xs="24" :sm="12" :md="8" :lg="6">
          <el-select v-model="queryParams.protectionLevel" placeholder="保护级别" clearable @change="handleQuery">
            <el-option
              v-for="dict in ich_protection_level"
              :key="dict.value"
              :label="dict.label"
              :value="dict.value"
            />
          </el-select>
        </el-col>
        <el-col :xs="24" :sm="12" :md="8" :lg="6">
          <el-select v-model="queryParams.ethnicGroup" placeholder="所属民族" clearable @change="handleQuery">
            <el-option
              v-for="dict in ich_ethnic_group"
              :key="dict.value"
              :label="dict.label"
              :value="dict.value"
            />
          </el-select>
        </el-col>
      </el-row>
    </div>

    <!-- 统计信息 -->
    <div class="stats-section">
      <el-row :gutter="20">
        <el-col :xs="12" :sm="6">
          <div class="stat-item">
            <div class="stat-number">{{ stats.totalCount || 0 }}</div>
            <div class="stat-label">非遗项目</div>
          </div>
        </el-col>
        <el-col :xs="12" :sm="6">
          <div class="stat-item">
            <div class="stat-number">{{ stats.categoryCount || 10 }}</div>
            <div class="stat-label">项目类别</div>
          </div>
        </el-col>
        <el-col :xs="12" :sm="6">
          <div class="stat-item">
            <div class="stat-number">{{ stats.ethnicCount || 12 }}</div>
            <div class="stat-label">涉及民族</div>
          </div>
        </el-col>
        <el-col :xs="12" :sm="6">
          <div class="stat-item">
            <div class="stat-number">{{ stats.regionCount || 14 }}</div>
            <div class="stat-label">覆盖地区</div>
          </div>
        </el-col>
      </el-row>
    </div>

    <!-- 项目卡片列表 -->
    <div class="project-grid">
      <el-row :gutter="20">
        <el-col 
          v-for="project in projectList" 
          :key="project.projectId"
          :xs="24" 
          :sm="12" 
          :md="8" 
          :lg="6"
          class="project-col"
        >
          <el-card class="project-card" :body-style="{ padding: '0px' }" shadow="hover" @click="goToDetail(project.projectId)">
            <div class="project-image-wrapper">
              <el-image 
                :src="project.coverImage || defaultImage" 
                fit="cover"
                class="project-image"
              >
                <template #error>
                  <div class="image-placeholder">
                    <el-icon><Picture /></el-icon>
                  </div>
                </template>
              </el-image>
              <div class="project-badge">
                <el-tag :type="getLevelType(project.protectionLevel)" size="small">
                  {{ getLevelLabel(project.protectionLevel) }}
                </el-tag>
              </div>
            </div>
            <div class="project-info">
              <h3 class="project-title">{{ project.projectName }}</h3>
              <div class="project-meta">
                <span class="meta-item">
                  <el-icon><Location /></el-icon>
                  {{ project.regionName || '广西' }}
                </span>
                <span class="meta-item">
                  <el-icon><User /></el-icon>
                  {{ getEthnicLabel(project.ethnicGroup) }}
                </span>
              </div>
              <div class="project-category">
                <el-tag type="info" size="small">{{ getCategoryLabel(project.projectCategory) }}</el-tag>
              </div>
              <p class="project-desc">{{ project.projectIntro || '暂无简介' }}</p>
              <div class="project-stats">
                <span class="stat">
                  <el-icon><View /></el-icon>
                  {{ project.viewCount || 0 }}
                </span>
                <span class="stat">
                  <el-icon><Star /></el-icon>
                  {{ project.likeCount || 0 }}
                </span>
              </div>
            </div>
          </el-card>
        </el-col>
      </el-row>
    </div>

    <!-- 分页 -->
    <div class="pagination-wrapper">
      <pagination
        v-show="total > 0"
        :total="total"
        v-model:page="queryParams.pageNum"
        v-model:limit="queryParams.pageSize"
        @pagination="getList"
      />
    </div>

    <!-- 空状态 -->
    <el-empty v-if="projectList.length === 0 && !loading" description="暂无相关项目" />
  </div>
</template>

<script setup name="IchExhibition">
import { listPublicProject } from "@/api/ich/project";
import { getStatistics } from "@/api/ich/statistics";
import defaultImg from '@/assets/images/default-project.jpg';

const { proxy } = getCurrentInstance();
const { ich_category, ich_protection_level, ich_ethnic_group } = proxy.useDict('ich_category', 'ich_protection_level', 'ich_ethnic_group');

const projectList = ref([]);
const loading = ref(false);
const total = ref(0);
const defaultImage = ref(defaultImg);
const stats = ref({});

const queryParams = reactive({
  pageNum: 1,
  pageSize: 12,
  projectName: null,
  projectCategory: null,
  protectionLevel: null,
  ethnicGroup: null
});

/** 查询项目列表 */
function getList() {
  loading.value = true;
  listPublicProject(queryParams).then(response => {
    projectList.value = response.rows;
    total.value = response.total;
    loading.value = false;
  });
}

/** 获取统计数据 */
function getStats() {
  getStatistics().then(response => {
    stats.value = response.data;
  });
}

/** 搜索按钮操作 */
function handleQuery() {
  queryParams.pageNum = 1;
  getList();
}

/** 跳转到详情页 */
function goToDetail(projectId) {
  proxy.$router.push('/exhibition/detail/' + projectId);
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

getList();
getStats();
</script>

<style scoped lang="scss">
.exhibition-container {
  background-color: #f5f7fa;
  min-height: 100vh;
  padding: 0;
}

.exhibition-banner {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  padding: 60px 20px;
  text-align: center;
  color: #fff;
  margin-bottom: 30px;

  .banner-title {
    font-size: 36px;
    font-weight: bold;
    margin-bottom: 15px;
    text-shadow: 2px 2px 4px rgba(0,0,0,0.2);
  }

  .banner-desc {
    font-size: 18px;
    opacity: 0.9;
  }
}

.filter-section {
  background: #fff;
  padding: 20px;
  margin: 0 20px 20px;
  border-radius: 8px;
  box-shadow: 0 2px 12px 0 rgba(0,0,0,0.05);
}

.stats-section {
  margin: 0 20px 30px;

  .stat-item {
    background: #fff;
    padding: 25px;
    border-radius: 8px;
    text-align: center;
    box-shadow: 0 2px 12px 0 rgba(0,0,0,0.05);

    .stat-number {
      font-size: 32px;
      font-weight: bold;
      color: #409EFF;
      margin-bottom: 8px;
    }

    .stat-label {
      font-size: 14px;
      color: #909399;
    }
  }
}

.project-grid {
  padding: 0 20px;

  .project-col {
    margin-bottom: 20px;
  }

  .project-card {
    cursor: pointer;
    transition: transform 0.3s, box-shadow 0.3s;
    border-radius: 8px;
    overflow: hidden;

    &:hover {
      transform: translateY(-5px);
      box-shadow: 0 8px 24px rgba(0,0,0,0.12);
    }

    .project-image-wrapper {
      position: relative;
      height: 200px;
      overflow: hidden;

      .project-image {
        width: 100%;
        height: 100%;
        transition: transform 0.3s;

        &:hover {
          transform: scale(1.05);
        }
      }

      .image-placeholder {
        width: 100%;
        height: 100%;
        display: flex;
        align-items: center;
        justify-content: center;
        background: #f0f2f5;
        color: #909399;
        font-size: 40px;
      }

      .project-badge {
        position: absolute;
        top: 10px;
        right: 10px;
      }
    }

    .project-info {
      padding: 15px;

      .project-title {
        font-size: 16px;
        font-weight: bold;
        margin-bottom: 10px;
        color: #303133;
        overflow: hidden;
        text-overflow: ellipsis;
        white-space: nowrap;
      }

      .project-meta {
        display: flex;
        gap: 15px;
        margin-bottom: 10px;
        font-size: 13px;
        color: #606266;

        .meta-item {
          display: flex;
          align-items: center;
          gap: 5px;
        }
      }

      .project-category {
        margin-bottom: 10px;
      }

      .project-desc {
        font-size: 13px;
        color: #909399;
        line-height: 1.5;
        overflow: hidden;
        text-overflow: ellipsis;
        display: -webkit-box;
        -webkit-line-clamp: 2;
        -webkit-box-orient: vertical;
        margin-bottom: 10px;
      }

      .project-stats {
        display: flex;
        gap: 20px;
        font-size: 13px;
        color: #909399;

        .stat {
          display: flex;
          align-items: center;
          gap: 5px;
        }
      }
    }
  }
}

.pagination-wrapper {
  padding: 20px;
  display: flex;
  justify-content: center;
}
</style>
