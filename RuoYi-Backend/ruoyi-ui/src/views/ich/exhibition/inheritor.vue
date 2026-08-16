<template>
  <div class="inheritor-showcase">
    <!-- 头部 -->
    <div class="page-banner">
      <h1>传承人风采</h1>
      <p>守艺匠心，薪火相传</p>
    </div>

    <!-- 筛选栏 -->
    <div class="filter-section">
      <div class="filter-bar">
        <el-row :gutter="16" type="flex" align="middle">
          <el-col :xs="24" :sm="8" :md="5">
            <el-select v-model="queryParams.inheritorLevel" placeholder="传承人级别" clearable size="medium" style="width:100%" @change="handleQuery">
              <el-option v-for="item in levelOptions" :key="item.value" :label="item.label" :value="item.value" />
            </el-select>
          </el-col>
          <el-col :xs="24" :sm="8" :md="5">
            <el-select v-model="queryParams.ethnicGroup" placeholder="所属民族" clearable size="medium" style="width:100%" @change="handleQuery">
              <el-option v-for="item in ethnicOptions" :key="item" :label="item" :value="item" />
            </el-select>
          </el-col>
          <el-col :xs="24" :sm="8" :md="5">
            <el-select v-model="queryParams.projectCategory" placeholder="非遗类别" clearable size="medium" style="width:100%" @change="handleQuery">
              <el-option v-for="item in categoryOptions" :key="item.value" :label="item.label" :value="item.value" />
            </el-select>
          </el-col>
          <el-col :xs="24" :sm="16" :md="6">
            <el-input v-model="queryParams.inheritorName" placeholder="搜索传承人姓名..." prefix-icon="el-icon-search" clearable size="medium" @keyup.enter.native="handleQuery" @clear="handleQuery" />
          </el-col>
          <el-col :xs="24" :sm="8" :md="3">
            <el-button type="primary" icon="el-icon-search" size="medium" style="width:100%" @click="handleQuery">搜索</el-button>
          </el-col>
        </el-row>
      </div>
    </div>

    <!-- 列表 -->
    <div class="content-section">
      <div v-if="loading" class="loading-wrap"><i class="el-icon-loading"></i><span>加载中...</span></div>

      <div v-else-if="inheritorList.length === 0" class="empty-wrap">
        <el-empty description="暂无传承人信息" />
      </div>

      <div v-else class="inheritor-grid">
        <el-card v-for="item in inheritorList" :key="item.inheritorId" shadow="hover" class="inheritor-card" body-style="padding: 0" @click.native="goDetail(item)">
          <div class="card-photo">
            <el-avatar :size="100" :src="item.photoUrl" icon="el-icon-user-solid" class="big-avatar" />
          </div>
          <div class="card-body">
            <h3 class="card-name">{{ item.inheritorName }}</h3>
            <el-tag size="mini" :type="levelTagType(item.inheritorLevel)" class="card-level">{{ levelFormat(item.inheritorLevel) }}</el-tag>
            <div class="card-meta">
              <p v-if="item.ethnicGroup"><i class="el-icon-s-custom"></i> {{ item.ethnicGroup }}</p>
              <p v-if="item.projectName"><i class="el-icon-collection-tag"></i> {{ item.projectName }}</p>
              <p v-if="item.regionName"><i class="el-icon-location-outline"></i> {{ item.regionName }}</p>
            </div>
            <p class="card-story" v-if="item.artSkills">{{ item.artSkills }}</p>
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
import { listPublicInheritor } from '@/api/ich/inheritor'

export default {
  name: 'InheritorShowcase',
  data() {
    return {
      loading: false,
      total: 0,
      inheritorList: [],
      queryParams: {
        pageNum: 1,
        pageSize: 12,
        inheritorName: undefined,
        inheritorLevel: undefined,
        ethnicGroup: undefined,
        projectCategory: undefined
      },
      levelOptions: [
        { value: '1', label: '国家级' },
        { value: '2', label: '自治区级' },
        { value: '3', label: '市级' },
        { value: '4', label: '县级' }
      ],
      categoryOptions: [
        { value: '1', label: '民间文学' },
        { value: '2', label: '传统音乐' },
        { value: '3', label: '传统舞蹈' },
        { value: '4', label: '传统戏剧' },
        { value: '5', label: '曲艺' },
        { value: '6', label: '传统体育游艺与杂技' },
        { value: '7', label: '传统美术' },
        { value: '8', label: '传统技艺' },
        { value: '9', label: '传统医药' },
        { value: '10', label: '民俗' }
      ],
      ethnicOptions: ['壮族','汉族','瑶族','苗族','侗族','仫佬族','毛南族','京族','水族','彝族','其他']
    }
  },
  created() {
    this.getList()
  },
  methods: {
    getList() {
      this.loading = true
      listPublicInheritor(this.queryParams).then(res => {
        this.inheritorList = res.rows || []
        this.total = res.total || 0
        this.loading = false
      }).catch(() => { this.loading = false })
    },
    handleQuery() {
      this.queryParams.pageNum = 1
      this.getList()
    },
    goDetail(item) {
      this.$router.push('/exhibition/inheritor/' + item.inheritorId)
    },
    levelFormat(v) { return { '1':'国家级','2':'自治区级','3':'市级','4':'县级' }[v] || v },
    levelTagType(v) { return { '1':'danger','2':'warning','3':'','4':'info' }[v] || 'info' }
  }
}
</script>

<style scoped>
.inheritor-showcase {
  min-height: 100vh;
  background: #f5f7fa;
}

.page-banner {
  height: 220px;
  background: linear-gradient(135deg, #4a1a5c 0%, #8b3a62 50%, #c76a3a 100%);
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  color: #fff;
}
.page-banner h1 { font-size: 34px; font-weight: 700; margin: 0 0 8px; letter-spacing: 6px; }
.page-banner p { font-size: 16px; opacity: 0.85; margin: 0; letter-spacing: 4px; }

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

.inheritor-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(260px, 1fr));
  gap: 20px;
}

.inheritor-card {
  border-radius: 12px;
  overflow: hidden;
  border: none;
  cursor: pointer;
  transition: transform 0.3s, box-shadow 0.3s;
  text-align: center;
}
.inheritor-card:hover {
  transform: translateY(-6px);
  box-shadow: 0 12px 32px rgba(0,0,0,0.12);
}

.card-photo {
  padding: 24px 0 12px;
  background: linear-gradient(to bottom, #f8f0ff 0%, #fff 100%);
}
.big-avatar {
  box-shadow: 0 4px 16px rgba(0,0,0,0.1);
}

.card-body { padding: 0 16px 20px; }
.card-name {
  font-size: 18px;
  font-weight: 600;
  color: #303133;
  margin: 0 0 6px;
}
.card-level { margin-bottom: 10px; }

.card-meta { margin-bottom: 8px; }
.card-meta p {
  margin: 0;
  font-size: 13px;
  color: #606266;
  line-height: 1.8;
}
.card-meta p i { color: #909399; margin-right: 4px; }

.card-story {
  font-size: 12px;
  color: #909399;
  line-height: 1.5;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
  margin: 0;
}

.pagination-wrap { text-align: center; padding-top: 20px; }

@media (max-width: 768px) {
  .page-banner { height: 180px; }
  .page-banner h1 { font-size: 26px; }
  .inheritor-grid { grid-template-columns: repeat(auto-fill, minmax(200px, 1fr)); }
}
</style>
