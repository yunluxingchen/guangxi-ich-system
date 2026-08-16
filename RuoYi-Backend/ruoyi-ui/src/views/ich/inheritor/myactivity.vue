<template>
  <div class="app-container">
    <el-tabs v-model="activeTab">
      <!-- 浏览活动 -->
      <el-tab-pane label="活动列表" name="browse">
        <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" label-width="80px">
          <el-form-item label="活动名称" prop="activityName">
            <el-input v-model="queryParams.activityName" placeholder="搜索活动" clearable @keyup.enter.native="handleQuery" />
          </el-form-item>
          <el-form-item label="活动类型" prop="activityType">
            <el-select v-model="queryParams.activityType" placeholder="全部类型" clearable>
              <el-option label="展览展示" value="1" />
              <el-option label="传习培训" value="2" />
              <el-option label="学术研讨" value="3" />
              <el-option label="演出表演" value="4" />
              <el-option label="其他" value="5" />
            </el-select>
          </el-form-item>
          <el-form-item>
            <el-button type="primary" icon="el-icon-search" size="mini" @click="handleQuery">搜索</el-button>
            <el-button icon="el-icon-refresh" size="mini" @click="resetQuery">重置</el-button>
          </el-form-item>
        </el-form>

        <el-row :gutter="16">
          <el-col :xs="24" :sm="12" :md="8" v-for="item in activityList" :key="item.activityId" style="margin-bottom:16px">
            <el-card shadow="hover" class="activity-card" :body-style="{ padding: '0' }">
              <div class="card-cover" :style="{ backgroundImage: 'url(' + getImageSrc(item.coverImage) + ')' }">
                <el-tag class="card-status-tag" :type="activityStatusType(item)" size="small">{{ activityStatusText(item) }}</el-tag>
              </div>
              <div class="card-body">
                <h4 class="card-title">{{ item.activityName }}</h4>
                <div class="card-meta">
                  <span><i class="el-icon-time"></i> {{ item.startTime }} ~ {{ item.endTime }}</span>
                </div>
                <div class="card-meta">
                  <span><i class="el-icon-location"></i> {{ item.location || '待定' }}</span>
                </div>
                <div class="card-meta">
                  <span><i class="el-icon-user"></i> {{ item.currentParticipants || 0 }} / {{ item.maxParticipants || '不限' }}</span>
                </div>
                <div class="card-actions">
                  <el-button size="small" type="text" @click="handleViewActivity(item)">查看详情</el-button>
                  <el-button size="small" type="primary" @click="handleSignup(item)"
                    :disabled="!canSignup(item)">{{ canSignup(item) ? '立即报名' : '无法报名' }}</el-button>
                </div>
              </div>
            </el-card>
          </el-col>
        </el-row>

        <el-empty v-if="activityList.length === 0 && !loading" description="暂无活动" />
        <pagination v-show="total > 0" :total="total" :page.sync="queryParams.pageNum" :limit.sync="queryParams.pageSize" @pagination="getActivityList" />
      </el-tab-pane>

      <!-- 我的报名 -->
      <el-tab-pane label="我的报名" name="signup">
        <el-table v-loading="signupLoading" :data="signupList">
          <el-table-column label="活动名称" prop="activityName" min-width="180" show-overflow-tooltip />
          <el-table-column label="报名人" prop="signupName" width="100" />
          <el-table-column label="联系电话" prop="signupPhone" width="130" />
          <el-table-column label="报名时间" prop="createTime" width="160" />
          <el-table-column label="状态" width="100" align="center">
            <template slot-scope="scope">
              <el-tag size="small" :type="signupTagType(scope.row.status)">{{ signupStatusMap[scope.row.status] || scope.row.status }}</el-tag>
            </template>
          </el-table-column>
          <el-table-column label="签到时间" width="160">
            <template slot-scope="scope">{{ scope.row.checkInTime || '—' }}</template>
          </el-table-column>
          <el-table-column label="操作" width="100" align="center">
            <template slot-scope="scope">
              <el-button size="mini" type="text" style="color:#f56c6c"
                v-if="scope.row.status === '0' || scope.row.status === '1'"
                @click="handleCancelSignup(scope.row)">取消报名</el-button>
            </template>
          </el-table-column>
        </el-table>
        <pagination v-show="signupTotal > 0" :total="signupTotal" :page.sync="signupQuery.pageNum" :limit.sync="signupQuery.pageSize" @pagination="getSignupList" />
      </el-tab-pane>
    </el-tabs>

    <!-- 报名对话框 -->
    <el-dialog title="活动报名" :visible.sync="signupOpen" width="500px" append-to-body>
      <el-form ref="signupForm" :model="signupForm" :rules="signupRules" label-width="90px">
        <el-form-item label="活动名称">
          <el-input :value="currentActivity.activityName" disabled />
        </el-form-item>
        <el-form-item label="姓名" prop="signupName">
          <el-input v-model="signupForm.signupName" placeholder="请输入姓名" />
        </el-form-item>
        <el-form-item label="联系电话" prop="signupPhone">
          <el-input v-model="signupForm.signupPhone" placeholder="请输入联系电话" maxlength="11" />
        </el-form-item>
        <el-form-item label="备注">
          <el-input type="textarea" v-model="signupForm.remark" :rows="2" placeholder="选填" />
        </el-form-item>
      </el-form>
      <div slot="footer">
        <el-button @click="signupOpen = false">取 消</el-button>
        <el-button type="primary" @click="submitSignup">确认报名</el-button>
      </div>
    </el-dialog>

    <!-- 活动详情抽屉 -->
    <el-drawer title="活动详情" :visible.sync="detailOpen" size="50%">
      <div style="padding:20px" v-if="activityDetail">
        <el-descriptions :column="2" border size="small">
          <el-descriptions-item label="活动名称">{{ activityDetail.activityName }}</el-descriptions-item>
          <el-descriptions-item label="活动类型">{{ typeMap[activityDetail.activityType] || activityDetail.activityType }}</el-descriptions-item>
          <el-descriptions-item label="开始时间">{{ activityDetail.startTime }}</el-descriptions-item>
          <el-descriptions-item label="结束时间">{{ activityDetail.endTime }}</el-descriptions-item>
          <el-descriptions-item label="活动地点">{{ activityDetail.location || '待定' }}</el-descriptions-item>
          <el-descriptions-item label="参与人数">{{ activityDetail.currentParticipants || 0 }} / {{ activityDetail.maxParticipants || '不限' }}</el-descriptions-item>
          <el-descriptions-item label="联系人">{{ activityDetail.contactPerson || '—' }}</el-descriptions-item>
          <el-descriptions-item label="联系电话">{{ activityDetail.contactPhone || '—' }}</el-descriptions-item>
        </el-descriptions>
        <el-divider content-position="left">活动介绍</el-divider>
        <p style="color:#606266;line-height:1.8;white-space:pre-wrap">{{ activityDetail.description || '暂无' }}</p>
      </div>
    </el-drawer>
  </div>
</template>

<script>
import { listActivity, getActivity, signupActivity, cancelSignup } from '@/api/ich/activity'
import request from '@/utils/request'

export default {
  name: 'MyActivity',
  data() {
    return {
      activeTab: 'browse',
      loading: false,
      activityList: [],
      total: 0,
      queryParams: { pageNum: 1, pageSize: 9, activityName: '', activityType: '', status: '0' },
      signupLoading: false,
      signupList: [],
      signupTotal: 0,
      signupQuery: { pageNum: 1, pageSize: 10 },
      signupOpen: false,
      signupForm: {},
      signupRules: {
        signupName: [{ required: true, message: '请输入姓名', trigger: 'blur' }],
        signupPhone: [{ required: true, message: '请输入联系电话', trigger: 'blur' }, { pattern: /^1[3-9]\d{9}$/, message: '请输入正确手机号', trigger: 'blur' }]
      },
      currentActivity: {},
      detailOpen: false,
      activityDetail: null,
      typeMap: { '1':'展览展示','2':'传习培训','3':'学术研讨','4':'演出表演','5':'其他' },
      signupStatusMap: { '0':'待确认','1':'已确认','2':'已取消','3':'已拒绝' }
    }
  },
  watch: {
    activeTab(val) {
      if (val === 'signup') this.getSignupList()
    }
  },
  created() {
    this.getActivityList()
  },
  methods: {
    getImageSrc(url) {
      if (!url) return 'https://via.placeholder.com/400x220?text=%E6%B4%BB%E5%8A%A8'
      if (url.startsWith('http://') || url.startsWith('https://')) return url
      return process.env.VUE_APP_BASE_API + url
    },
    getActivityList() {
      this.loading = true
      listActivity(this.queryParams).then(res => {
        this.activityList = res.rows
        this.total = res.total
        this.loading = false
      }).catch(() => { this.loading = false })
    },
    handleQuery() {
      this.queryParams.pageNum = 1
      this.getActivityList()
    },
    resetQuery() {
      this.resetForm('queryForm')
      this.handleQuery()
    },
    resetForm(refName) {
      if (this.$refs[refName]) this.$refs[refName].resetFields()
    },
    getSignupList() {
      this.signupLoading = true
      request({ url: '/ich/activity/signup/list/0', method: 'get', params: this.signupQuery }).then(res => {
        this.signupList = res.rows || []
        this.signupTotal = res.total || 0
        this.signupLoading = false
      }).catch(() => { this.signupLoading = false; this.signupList = [] })
    },
    activityStatusText(item) {
      const now = new Date()
      const start = new Date(item.startTime)
      const end = new Date(item.endTime)
      if (now < start) return '即将开始'
      if (now >= start && now <= end) return '进行中'
      return '已结束'
    },
    activityStatusType(item) {
      const now = new Date()
      const start = new Date(item.startTime)
      const end = new Date(item.endTime)
      if (now < start) return 'warning'
      if (now >= start && now <= end) return 'success'
      return 'info'
    },
    canSignup(item) {
      const now = new Date()
      const start = new Date(item.startTime)
      if (now >= start) return false
      if (item.maxParticipants && item.currentParticipants >= item.maxParticipants) return false
      return true
    },
    handleSignup(item) {
      this.currentActivity = item
      this.signupForm = { activityId: item.activityId, signupName: this.$store.getters.name, signupPhone: '', remark: '' }
      this.signupOpen = true
    },
    submitSignup() {
      this.$refs.signupForm.validate(valid => {
        if (valid) {
          signupActivity(this.signupForm).then(() => {
            this.$modal.msgSuccess('报名成功')
            this.signupOpen = false
            this.getActivityList()
          })
        }
      })
    },
    handleCancelSignup(row) {
      this.$modal.confirm('确认取消报名？').then(() => {
        return cancelSignup(row.signupId)
      }).then(() => {
        this.$modal.msgSuccess('已取消')
        this.getSignupList()
      }).catch(() => {})
    },
    handleViewActivity(item) {
      getActivity(item.activityId).then(res => {
        this.activityDetail = res.data
        this.detailOpen = true
      })
    },
    signupTagType(v) { return { '0':'warning','1':'success','2':'info','3':'danger' }[v] || 'info' }
  }
}
</script>

<style scoped>
.activity-card { border-radius: 8px; overflow: hidden; }
.card-cover {
  height: 140px;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  background-size: cover;
  background-position: center;
  position: relative;
}
.card-status-tag { position: absolute; top: 10px; right: 10px; }
.card-body { padding: 14px; }
.card-title { margin: 0 0 10px; font-size: 15px; color: #303133; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }
.card-meta { font-size: 13px; color: #909399; margin-bottom: 6px; }
.card-meta i { margin-right: 4px; }
.card-actions { margin-top: 12px; display: flex; justify-content: space-between; align-items: center; }
</style>
