<template>
  <div class="app-container">
    <el-card>
      <div slot="header"><span>我的评论</span></div>
      <el-table v-loading="loading" :data="commentList" style="width:100%">
        <el-table-column label="评论内容" prop="content" min-width="300" show-overflow-tooltip />
        <el-table-column label="评论对象" width="200">
          <template slot-scope="scope">
            <el-link type="primary" @click="goToProject(scope.row)">{{ scope.row.projectName || '非遗项目' }}</el-link>
          </template>
        </el-table-column>
        <el-table-column label="评论时间" prop="createTime" width="160" />
        <el-table-column label="点赞数" prop="likeCount" width="80" align="center">
          <template slot-scope="scope">
            <span><i class="el-icon-thumb"></i> {{ scope.row.likeCount || 0 }}</span>
          </template>
        </el-table-column>
        <el-table-column label="操作" width="80" align="center">
          <template slot-scope="scope">
            <el-button size="mini" type="text" style="color:#f56c6c" @click="handleDelete(scope.row)">删除</el-button>
          </template>
        </el-table-column>
      </el-table>
      <el-empty v-if="commentList.length === 0 && !loading" description="暂无评论，去数字展厅看看吧！">
        <el-button type="primary" size="small" @click="$router.push('/exhibition')">浏览展厅</el-button>
      </el-empty>
      <pagination v-show="total > 0" :total="total" :page.sync="queryParams.pageNum" :limit.sync="queryParams.pageSize" @pagination="getList" />
    </el-card>
  </div>
</template>

<script>
import request from '@/utils/request'

export default {
  name: 'MyComment',
  data() {
    return {
      loading: false,
      commentList: [],
      total: 0,
      queryParams: { pageNum: 1, pageSize: 10 }
    }
  },
  created() {
    this.getList()
  },
  methods: {
    getList() {
      this.loading = true
      request({ url: '/ich/comment/my', method: 'get', params: this.queryParams }).then(res => {
        this.commentList = res.rows || []
        this.total = res.total || 0
        this.loading = false
      }).catch(() => { this.loading = false; this.commentList = [] })
    },
    handleDelete(row) {
      this.$modal.confirm('确认删除该评论？').then(() => {
        return request({ url: '/ich/comment/' + row.commentId, method: 'delete' })
      }).then(() => {
        this.$modal.msgSuccess('删除成功')
        this.getList()
      }).catch(() => {})
    },
    goToProject(row) {
      if (row.projectId) {
        this.$router.push('/exhibition/detail/' + row.projectId)
      }
    }
  }
}
</script>
