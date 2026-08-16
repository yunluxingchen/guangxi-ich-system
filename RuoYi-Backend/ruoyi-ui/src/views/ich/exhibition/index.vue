<template>
  <div class="exhibition-page">
    <!-- Hero Banner -->
    <div class="hero-banner">
      <div class="hero-overlay"></div>
      <div class="hero-content">
        <h1 class="hero-title">广西非物质文化遗产数字展厅</h1>
        <p class="hero-subtitle">传承千年文脉，守护民族记忆</p>
        <div class="hero-stats">
          <div class="hero-stats__item">
            <span class="hero-stats__value">{{ total }}</span>
            <span class="hero-stats__label">展示项目</span>
          </div>
          <div class="hero-stats__divider"></div>
          <div class="hero-stats__item">
            <span class="hero-stats__value">{{ categoryOptions.length }}</span>
            <span class="hero-stats__label">非遗类别</span>
          </div>
          <div class="hero-stats__divider"></div>
          <div class="hero-stats__item">
            <span class="hero-stats__value">14</span>
            <span class="hero-stats__label">覆盖地市</span>
          </div>
        </div>
      </div>
    </div>

    <!-- 筛选栏 -->
    <div class="filter-section">
      <div class="filter-bar">
        <el-row :gutter="16" type="flex" align="middle">
          <el-col :xs="24" :sm="12" :md="5" :lg="5">
            <el-select
              v-model="queryParams.categoryId"
              placeholder="非遗类别"
              clearable
              size="medium"
              style="width: 100%"
              @change="handleQuery"
            >
              <el-option
                v-for="item in categoryOptions"
                :key="item.value"
                :label="item.label"
                :value="item.value"
              />
            </el-select>
          </el-col>
          <el-col :xs="24" :sm="12" :md="5" :lg="5">
            <el-select
              v-model="queryParams.protectionLevel"
              placeholder="保护级别"
              clearable
              size="medium"
              style="width: 100%"
              @change="handleQuery"
            >
              <el-option
                v-for="item in levelOptions"
                :key="item.value"
                :label="item.label"
                :value="item.value"
              />
            </el-select>
          </el-col>
          <el-col :xs="24" :sm="12" :md="5" :lg="5">
            <el-select
              v-model="queryParams.ethnicGroup"
              placeholder="所属民族"
              clearable
              size="medium"
              style="width: 100%"
              @change="handleQuery"
            >
              <el-option
                v-for="item in ethnicOptions"
                :key="item"
                :label="item"
                :value="item"
              />
            </el-select>
          </el-col>
          <el-col :xs="24" :sm="12" :md="6" :lg="6">
            <el-input
              v-model="queryParams.projectName"
              placeholder="搜索项目名称..."
              prefix-icon="el-icon-search"
              clearable
              size="medium"
              @keyup.enter.native="handleQuery"
              @clear="handleQuery"
            />
          </el-col>
          <el-col :xs="24" :sm="24" :md="3" :lg="3">
            <el-button
              type="primary"
              icon="el-icon-search"
              size="medium"
              style="width: 100%"
              @click="handleQuery"
            >搜索</el-button>
          </el-col>
        </el-row>
      </div>
    </div>

    <!-- 项目卡片网格 -->
    <div class="content-section">
      <div v-if="loading" class="loading-wrap">
        <i class="el-icon-loading"></i>
        <span>加载中...</span>
      </div>

      <div v-else-if="projectList.length === 0" class="empty-wrap">
        <el-empty description="暂无展示项目，请调整筛选条件" />
      </div>

      <el-row v-else :gutter="20" class="project-grid">
        <el-col
          v-for="item in projectList"
          :key="item.projectId"
          :xs="24"
          :sm="12"
          :md="8"
          :lg="6"
          class="project-col"
        >
          <el-card
            shadow="hover"
            class="project-card"
            body-style="padding: 0"
            @click.native="handleDetail(item)"
          >
            <div class="project-card__cover">
              <img
                :src="getImageSrc(item.coverImage)"
                :alt="item.projectName"
                class="project-card__image"
                @error="handleImgError"
              />
              <div class="project-card__badge" v-if="item.protectionLevel">
                <el-tag size="mini" :type="levelTagType(item.protectionLevel)" effect="dark">
                  {{ levelFormat(item.protectionLevel) }}
                </el-tag>
              </div>
            </div>
            <div class="project-card__body">
              <h3 class="project-card__title" :title="item.projectName">{{ item.projectName }}</h3>
              <p class="project-card__desc" v-if="item.description">{{ item.description }}</p>
              <div class="project-card__tags">
                <el-tag size="mini" type="primary" effect="plain" v-if="item.categoryId">
                  {{ categoryFormat(item.categoryId) }}
                </el-tag>
                <el-tag size="mini" effect="plain" v-if="item.ethnicGroup">
                  {{ item.ethnicGroup }}
                </el-tag>
              </div>
              <div class="project-card__footer">
                <span class="project-card__region" v-if="item.regionName">
                  <i class="el-icon-location-outline"></i>
                  {{ item.regionName }}
                </span>
                <span class="project-card__views">
                  <i class="el-icon-view"></i>
                  {{ item.viewCount || 0 }}
                </span>
              </div>
            </div>
          </el-card>
        </el-col>
      </el-row>

      <!-- 分页 -->
      <div class="pagination-wrap" v-show="total > 0">
        <el-pagination
          background
          :current-page.sync="queryParams.pageNum"
          :page-sizes="[8, 12, 16, 24]"
          :page-size.sync="queryParams.pageSize"
          layout="total, sizes, prev, pager, next, jumper"
          :total="total"
          @size-change="getList"
          @current-change="getList"
        />
      </div>
    </div>
  </div>
</template>

<script>
import { listPublicProject } from "@/api/ich/project";

export default {
  name: "IchExhibition",
  data() {
    return {
      loading: false,
      total: 0,
      projectList: [],
      defaultCover: "https://via.placeholder.com/400x260?text=%E9%9D%9E%E9%81%97%E9%A1%B9%E7%9B%AE",
      queryParams: {
        pageNum: 1,
        pageSize: 12,
        projectName: undefined,
        categoryId: undefined,
        protectionLevel: undefined,
        ethnicGroup: undefined
      },
      categoryOptions: [
        { value: 1, label: "民间文学" },
        { value: 2, label: "传统音乐" },
        { value: 3, label: "传统舞蹈" },
        { value: 4, label: "传统戏剧" },
        { value: 5, label: "曲艺" },
        { value: 6, label: "传统体育游艺与杂技" },
        { value: 7, label: "传统美术" },
        { value: 8, label: "传统技艺" },
        { value: 9, label: "传统医药" },
        { value: 10, label: "民俗" }
      ],
      levelOptions: [
        { value: 1, label: "国家级" },
        { value: 2, label: "自治区级" },
        { value: 3, label: "市级" },
        { value: 4, label: "县级" }
      ],
      ethnicOptions: [
        "壮族", "汉族", "瑶族", "苗族", "侗族",
        "仫佬族", "毛南族", "京族", "水族", "彝族", "其他"
      ]
    };
  },
  created() {
    this.getList();
  },
  methods: {
    getList() {
      this.loading = true;
      listPublicProject(this.queryParams).then(response => {
        this.projectList = response.rows || [];
        this.total = response.total || 0;
        this.loading = false;
      }).catch(() => {
        this.loading = false;
      });
    },
    handleQuery() {
      this.queryParams.pageNum = 1;
      this.getList();
    },
    handleDetail(item) {
      this.$router.push({ path: "/exhibition/detail/" + item.projectId });
    },
    handleImgError(e) {
      e.target.src = this.defaultCover;
    },
    getImageSrc(url) {
      if (!url) return this.defaultCover;
      if (url.startsWith('http://') || url.startsWith('https://')) return url;
      return process.env.VUE_APP_BASE_API + url;
    },
    categoryFormat(categoryId) {
      const item = this.categoryOptions.find(o => o.value === categoryId);
      return item ? item.label : categoryId;
    },
    levelFormat(level) {
      const item = this.levelOptions.find(o => o.value === level);
      return item ? item.label : level;
    },
    levelTagType(level) {
      const map = { 1: "danger", 2: "warning", 3: "", 4: "info" };
      return map[level] || "info";
    }
  }
};
</script>

<style scoped>
.exhibition-page {
  min-height: 100vh;
  background: #f5f7fa;
}

/* Hero Banner */
.hero-banner {
  position: relative;
  height: 320px;
  background: linear-gradient(135deg, #1a3a5c 0%, #2c6e49 50%, #4c956c 100%);
  display: flex;
  align-items: center;
  justify-content: center;
  overflow: hidden;
}

.hero-overlay {
  position: absolute;
  inset: 0;
  background:
    radial-gradient(ellipse at 20% 50%, rgba(255,255,255,0.08) 0%, transparent 50%),
    radial-gradient(ellipse at 80% 20%, rgba(255,255,255,0.05) 0%, transparent 50%);
}

.hero-content {
  position: relative;
  z-index: 2;
  text-align: center;
  color: #fff;
}

.hero-title {
  font-size: 38px;
  font-weight: 700;
  letter-spacing: 6px;
  margin-bottom: 12px;
  text-shadow: 0 2px 8px rgba(0, 0, 0, 0.25);
}

.hero-subtitle {
  font-size: 18px;
  opacity: 0.85;
  letter-spacing: 4px;
  margin-bottom: 32px;
}

.hero-stats {
  display: inline-flex;
  align-items: center;
  background: rgba(255, 255, 255, 0.12);
  backdrop-filter: blur(10px);
  border-radius: 12px;
  padding: 16px 40px;
  gap: 32px;
}

.hero-stats__item {
  display: flex;
  flex-direction: column;
  align-items: center;
}

.hero-stats__value {
  font-size: 28px;
  font-weight: 700;
  line-height: 1.2;
}

.hero-stats__label {
  font-size: 13px;
  opacity: 0.8;
  margin-top: 4px;
}

.hero-stats__divider {
  width: 1px;
  height: 36px;
  background: rgba(255, 255, 255, 0.3);
}

/* 筛选栏 */
.filter-section {
  max-width: 1200px;
  margin: -40px auto 0;
  padding: 0 20px;
  position: relative;
  z-index: 10;
}

.filter-bar {
  background: #fff;
  border-radius: 12px;
  padding: 20px 24px;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
}

.filter-bar .el-col {
  margin-bottom: 8px;
}

/* 内容区域 */
.content-section {
  max-width: 1200px;
  margin: 0 auto;
  padding: 32px 20px 40px;
}

.loading-wrap,
.empty-wrap {
  text-align: center;
  padding: 80px 0;
  color: #909399;
  font-size: 16px;
}

.loading-wrap i {
  font-size: 32px;
  display: block;
  margin-bottom: 12px;
}

/* 项目卡片 */
.project-col {
  margin-bottom: 20px;
}

.project-card {
  border-radius: 10px;
  overflow: hidden;
  border: none;
  cursor: pointer;
  transition: transform 0.3s ease, box-shadow 0.3s ease;
  height: 100%;
}

.project-card:hover {
  transform: translateY(-6px);
  box-shadow: 0 12px 32px rgba(0, 0, 0, 0.12);
}

.project-card__cover {
  position: relative;
  height: 180px;
  overflow: hidden;
  background: #f0f2f5;
}

.project-card__image {
  width: 100%;
  height: 100%;
  object-fit: cover;
  transition: transform 0.4s ease;
}

.project-card:hover .project-card__image {
  transform: scale(1.06);
}

.project-card__badge {
  position: absolute;
  top: 10px;
  right: 10px;
}

.project-card__body {
  padding: 16px;
}

.project-card__title {
  font-size: 16px;
  font-weight: 600;
  color: #303133;
  margin: 0 0 8px 0;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.project-card__desc {
  font-size: 13px;
  color: #909399;
  line-height: 1.5;
  margin: 0 0 10px 0;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

.project-card__tags {
  display: flex;
  flex-wrap: wrap;
  gap: 6px;
  margin-bottom: 12px;
}

.project-card__footer {
  display: flex;
  justify-content: space-between;
  align-items: center;
  font-size: 12px;
  color: #909399;
  padding-top: 10px;
  border-top: 1px solid #f0f2f5;
}

.project-card__region i,
.project-card__views i {
  margin-right: 3px;
}

.project-card__views {
  display: flex;
  align-items: center;
}

.project-card__region {
  display: flex;
  align-items: center;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
  max-width: 60%;
}

/* 分页 */
.pagination-wrap {
  text-align: center;
  padding: 20px 0 0;
}

/* 响应式 */
@media (max-width: 768px) {
  .hero-banner {
    height: 240px;
  }
  .hero-title {
    font-size: 24px;
    letter-spacing: 3px;
  }
  .hero-subtitle {
    font-size: 14px;
    letter-spacing: 2px;
  }
  .hero-stats {
    padding: 12px 20px;
    gap: 16px;
  }
  .hero-stats__value {
    font-size: 20px;
  }
  .filter-section {
    margin-top: -30px;
  }
}
</style>
