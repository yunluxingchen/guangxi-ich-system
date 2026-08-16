<template>
  <div class="app-container exhibition-projects">
    <!-- 搜索/筛选区域 -->
    <el-card shadow="never" class="filter-card">
      <el-form :inline="true" :model="queryParams" size="small">
        <el-form-item label="类别">
          <el-select v-model="queryParams.categoryId" placeholder="全部类别" clearable @change="handleQuery">
            <el-option v-for="item in categoryOptions" :key="item.id" :label="item.label" :value="item.id" />
          </el-select>
        </el-form-item>
        <el-form-item label="级别">
          <el-select v-model="queryParams.protectionLevel" placeholder="全部级别" clearable @change="handleQuery">
            <el-option label="国家级" value="1" />
            <el-option label="自治区级" value="2" />
            <el-option label="市级" value="3" />
            <el-option label="县级" value="4" />
          </el-select>
        </el-form-item>
        <el-form-item label="民族">
          <el-select v-model="queryParams.ethnicGroup" placeholder="全部民族" clearable @change="handleQuery">
            <el-option label="壮族" value="壮族" />
            <el-option label="瑶族" value="瑶族" />
            <el-option label="苗族" value="苗族" />
            <el-option label="侗族" value="侗族" />
            <el-option label="仫佬族" value="仫佬族" />
            <el-option label="毛南族" value="毛南族" />
            <el-option label="京族" value="京族" />
            <el-option label="彝族" value="彝族" />
            <el-option label="水族" value="水族" />
            <el-option label="汉族" value="汉族" />
            <el-option label="其他" value="其他" />
          </el-select>
        </el-form-item>
        <el-form-item>
          <el-input
            v-model="queryParams.projectName"
            placeholder="搜索关键词"
            prefix-icon="el-icon-search"
            clearable
            @keyup.enter.native="handleQuery"
            @clear="handleQuery"
          />
        </el-form-item>
        <el-form-item>
          <el-button type="primary" icon="el-icon-search" @click="handleQuery">搜索</el-button>
          <el-button icon="el-icon-refresh" @click="resetQuery">重置</el-button>
        </el-form-item>
      </el-form>
    </el-card>

    <!-- 项目卡片列表 -->
    <div v-loading="loading" class="project-grid">
      <div
        v-for="item in projectList"
        :key="item.projectId"
        class="project-card"
        @click="goDetail(item.projectId)"
      >
        <div class="project-card__cover">
          <img :src="getImageSrc(item.coverImage)" :alt="item.projectName" />
        </div>
        <div class="project-card__body">
          <h3 class="project-card__title">{{ item.projectName }}</h3>
          <div class="project-card__tags">
            <el-tag size="mini" type="primary">{{ item.categoryName || '未分类' }}</el-tag>
            <el-tag size="mini" :type="levelTagType(item.protectionLevel)">{{ levelText(item.protectionLevel) }}</el-tag>
          </div>
          <div class="project-card__meta">
            <span v-if="item.region"><i class="el-icon-location-outline"></i> {{ item.region }}</span>
            <span v-if="item.ethnicGroup"><i class="el-icon-user"></i> {{ item.ethnicGroup }}</span>
          </div>
          <p class="project-card__desc">{{ item.description || '暂无简介' }}</p>
          <div class="project-card__footer">
            <span><i class="el-icon-view"></i> {{ item.viewCount || 0 }}</span>
          </div>
        </div>
      </div>

      <div v-if="!loading && projectList.length === 0" class="empty-tip">
        <el-empty description="暂无项目数据" />
      </div>
    </div>

    <!-- 分页 -->
    <div class="pagination-wrapper">
      <el-pagination
        background
        :current-page.sync="queryParams.pageNum"
        :page-sizes="[9, 18, 27, 36]"
        :page-size.sync="queryParams.pageSize"
        layout="total, sizes, prev, pager, next, jumper"
        :total="total"
        @size-change="getList"
        @current-change="getList"
      />
    </div>
  </div>
</template>

<script>
import { listPublicProject } from "@/api/ich/project";

export default {
  name: "ExhibitionProjects",
  data() {
    return {
      loading: false,
      projectList: [],
      total: 0,
      defaultCover: "https://via.placeholder.com/400x240?text=非遗项目",
      queryParams: {
        pageNum: 1,
        pageSize: 9,
        projectName: undefined,
        categoryId: undefined,
        protectionLevel: undefined,
        ethnicGroup: undefined
      },
      categoryOptions: [
        { id: 1, label: "民间文学" },
        { id: 2, label: "传统音乐" },
        { id: 3, label: "传统舞蹈" },
        { id: 4, label: "传统戏剧" },
        { id: 5, label: "曲艺" },
        { id: 6, label: "传统体育、游艺与杂技" },
        { id: 7, label: "传统美术" },
        { id: 8, label: "传统技艺" },
        { id: 9, label: "传统医药" },
        { id: 10, label: "民俗" }
      ]
    };
  },
  created() {
    this.getList();
  },
  methods: {
    getImageSrc(url) {
      if (!url) return this.defaultCover;
      if (url.startsWith('http://') || url.startsWith('https://')) return url;
      return process.env.VUE_APP_BASE_API + url;
    },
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
    resetQuery() {
      this.queryParams = {
        pageNum: 1,
        pageSize: 9,
        projectName: undefined,
        categoryId: undefined,
        protectionLevel: undefined,
        ethnicGroup: undefined
      };
      this.getList();
    },
    goDetail(id) {
      this.$router.push("/exhibition/detail/" + id);
    },
    levelText(level) {
      const map = { "1": "国家级", "2": "自治区级", "3": "市级", "4": "县级" };
      return map[String(level)] || "未知";
    },
    levelTagType(level) {
      const map = { "1": "danger", "2": "warning", "3": "", "4": "info" };
      return map[String(level)] || "info";
    }
  }
};
</script>

<style scoped>
.filter-card {
  margin-bottom: 20px;
}

.project-grid {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 20px;
  min-height: 200px;
}

.project-card {
  background: #fff;
  border-radius: 8px;
  overflow: hidden;
  box-shadow: 0 2px 12px 0 rgba(0, 0, 0, 0.06);
  cursor: pointer;
  transition: transform 0.25s, box-shadow 0.25s;
}

.project-card:hover {
  transform: translateY(-4px);
  box-shadow: 0 6px 20px 0 rgba(0, 0, 0, 0.12);
}

.project-card__cover {
  width: 100%;
  height: 180px;
  overflow: hidden;
  background: #f5f7fa;
}

.project-card__cover img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  display: block;
}

.project-card__body {
  padding: 14px 16px 16px;
}

.project-card__title {
  font-size: 16px;
  font-weight: 600;
  color: #303133;
  margin: 0 0 8px;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.project-card__tags {
  display: flex;
  gap: 6px;
  flex-wrap: wrap;
  margin-bottom: 8px;
}

.project-card__meta {
  display: flex;
  gap: 14px;
  font-size: 13px;
  color: #909399;
  margin-bottom: 8px;
}

.project-card__meta i {
  margin-right: 2px;
}

.project-card__desc {
  font-size: 13px;
  color: #606266;
  line-height: 1.6;
  margin: 0 0 10px;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

.project-card__footer {
  font-size: 13px;
  color: #909399;
}

.project-card__footer i {
  margin-right: 3px;
}

.empty-tip {
  grid-column: 1 / -1;
  display: flex;
  justify-content: center;
  align-items: center;
  min-height: 300px;
}

.pagination-wrapper {
  margin-top: 24px;
  display: flex;
  justify-content: center;
}

@media (max-width: 1200px) {
  .project-grid {
    grid-template-columns: repeat(2, 1fr);
  }
}

@media (max-width: 768px) {
  .project-grid {
    grid-template-columns: 1fr;
  }
}
</style>
