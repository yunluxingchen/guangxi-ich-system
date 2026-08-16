<template>
  <div class="app-container">
    <el-card>
      <div slot="header"><span>我的活动报名记录</span></div>
      <el-table v-loading="loading" :data="signupList" style="width:100%">
        <el-table-column label="活动名称" prop="activityName" min-width="200" show-overflow-tooltip />
        <el-table-column label="报名人" prop="signupName" width="100" />
        <el-table-column label="联系电话" prop="signupPhone" width="130" />
        <el-table-column label="报名时间" prop="createTime" width="160" />
        <el-table-column label="状态" width="100" align="center">
          <template slot-scope="scope">
            <el-tag size="small" :type="tagType(scope.row.status)">{{ statusMap[scope.row.status] || scope.row.status }}</el-tag>
          </template>
        </el-table-column>
        <el-table-column label="签到时间" width="160">
          <template slot-scope="scope">{{ scope.row.checkInTime || '—' }}</template>
        </el-table-column>
        <el-table-column label="操作" width="100" align="center">
          <template slot-scope="scope">
            <el-button size="mini" type="text" style="color:#f56c6c"
              v-if="scope.row.status === '0' || scope.row.status === '1'"
              @click="handleCancel(scope.row)">取消报名</el-button>
          </template>
        </el-table-column>
      </el-table>
      <el-empty v-if="signupList.length === 0 && !loading" description="暂无报名记录，快去参与非遗活动吧！">
        <el-button type="primary" size="small" @click="$router.push('/public/activity/list')">浏览活动</el-button>
      </el-empty>
      <pagination v-show="total > 0" :total="total" :page.sync="queryParams.pageNum" :limit.sync="queryParams.pageSize" @pagination="getList" />
    </el-card>
  </div>
</template>

<script>
import { cancelSignup } from '@/api/ich/activity'
import request from '@/utils/request'

export default {
  name: 'MySignup',
  data() {
    return {
      loading: false,
      signupList: [],
      total: 0,
      queryParams: { pageNum: 1, pageSize: 10 },
      statusMap: { '0':'待确认','1':'已确认','2':'已取消','3':'已拒绝' }
    }
  },
  created() {
    this.getList()
  },
  methods: {
    getList() {
      this.loading = true
      request({ url: '/ich/activity/signup/my', method: 'get', params: this.queryParams }).then(res => {
        this.signupList = res.rows || []
        this.total = res.total || 0
        this.loading = false
      }).catch(() => { this.loading = false; this.signupList = [] })
    },
    handleCancel(row) {
      this.$modal.confirm('确认取消报名？').then(() => {
        return cancelSignup(row.signupId)
      }).then(() => {
        this.$modal.msgSuccess('已取消报名')
        this.getList()
      }).catch(() => {})
    },
    tagType(v) { return { '0':'warning','1':'success','2':'info','3':'danger' }[v] || 'info' }
  }
}
</script>
