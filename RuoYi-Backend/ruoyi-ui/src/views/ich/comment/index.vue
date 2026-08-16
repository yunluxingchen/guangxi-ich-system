<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="项目" prop="projectId">
        <el-input v-model="queryParams.projectName" placeholder="请输入项目名称" clearable size="small" @keyup.enter.native="handleQuery" />
      </el-form-item>
      <el-form-item label="评论人" prop="commentName">
        <el-input v-model="queryParams.commentName" placeholder="请输入评论人" clearable size="small" @keyup.enter.native="handleQuery" />
      </el-form-item>
      <el-form-item label="状态" prop="status">
        <el-select v-model="queryParams.status" placeholder="请选择状态" clearable size="small">
          <el-option label="正常" value="0" />
          <el-option label="待审核" value="1" />
          <el-option label="已屏蔽" value="2" />
        </el-select>
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="el-icon-search" size="mini" @click="handleQuery">搜索</el-button>
        <el-button icon="el-icon-refresh" size="mini" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button type="danger" plain icon="el-icon-delete" size="mini" :disabled="multiple" @click="handleDelete" v-hasPermi="['ich:comment:remove']">删除</el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="commentList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="评论ID" align="center" prop="commentId" width="70" />
      <el-table-column label="所属项目" align="center" prop="projectName" min-width="140" :show-overflow-tooltip="true" />
      <el-table-column label="评论人" align="center" prop="commentName" width="100" />
      <el-table-column label="评论内容" align="center" prop="content" min-width="200" :show-overflow-tooltip="true" />
      <el-table-column label="类型" align="center" prop="commentType" width="80">
        <template slot-scope="scope">
          <el-tag v-if="scope.row.commentType === '0'" size="mini">公众</el-tag>
          <el-tag v-else-if="scope.row.commentType === '1'" size="mini" type="success">传承人</el-tag>
          <el-tag v-else-if="scope.row.commentType === '2'" size="mini" type="warning">管理员</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="点赞数" align="center" prop="likeCount" width="70" />
      <el-table-column label="状态" align="center" prop="status" width="80">
        <template slot-scope="scope">
          <el-tag v-if="scope.row.status === '0'" size="mini" type="success">正常</el-tag>
          <el-tag v-else-if="scope.row.status === '1'" size="mini" type="warning">待审核</el-tag>
          <el-tag v-else-if="scope.row.status === '2'" size="mini" type="danger">已屏蔽</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="评论时间" align="center" prop="createTime" width="160" />
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width" width="180">
        <template slot-scope="scope">
          <el-button v-if="scope.row.status === '1'" size="mini" type="text" icon="el-icon-check" @click="handleAudit(scope.row, '0')" v-hasPermi="['ich:comment:audit']">通过</el-button>
          <el-button v-if="scope.row.status === '1'" size="mini" type="text" icon="el-icon-close" @click="handleAudit(scope.row, '2')" v-hasPermi="['ich:comment:audit']">屏蔽</el-button>
          <el-button v-if="scope.row.status === '0'" size="mini" type="text" icon="el-icon-circle-close" @click="handleAudit(scope.row, '2')" v-hasPermi="['ich:comment:audit']">屏蔽</el-button>
          <el-button size="mini" type="text" icon="el-icon-delete" @click="handleDelete(scope.row)" v-hasPermi="['ich:comment:remove']">删除</el-button>
        </template>
      </el-table-column>
    </el-table>

    <pagination v-show="total > 0" :total="total" :page.sync="queryParams.pageNum" :limit.sync="queryParams.pageSize" @pagination="getList" />
  </div>
</template>

<script>
import { listComment, delComment } from '@/api/ich/comment'
import request from '@/utils/request'

export default {
  name: 'IchComment',
  data() {
    return {
      loading: true,
      ids: [],
      multiple: true,
      showSearch: true,
      total: 0,
      commentList: [],
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        projectName: null,
        commentName: null,
        status: null
      }
    }
  },
  created() {
    this.getList()
  },
  methods: {
    getList() {
      this.loading = true
      listComment(this.queryParams).then(response => {
        this.commentList = response.rows
        this.total = response.total
        this.loading = false
      })
    },
    handleQuery() {
      this.queryParams.pageNum = 1
      this.getList()
    },
    resetQuery() {
      this.resetForm('queryForm')
      this.handleQuery()
    },
    handleSelectionChange(selection) {
      this.ids = selection.map(item => item.commentId)
      this.multiple = !selection.length
    },
    handleAudit(row, status) {
      const statusText = status === '0' ? '通过' : '屏蔽'
      this.$modal.confirm('确认' + statusText + '该评论吗？').then(() => {
        return request({
          url: '/ich/comment/audit/' + row.commentId + '/' + status,
          method: 'put'
        })
      }).then(() => {
        this.getList()
        this.$modal.msgSuccess('操作成功')
      }).catch(() => {})
    },
    handleDelete(row) {
      const commentIds = row.commentId || this.ids
      this.$modal.confirm('是否确认删除评论编号为"' + commentIds + '"的数据项？').then(() => {
        return delComment(commentIds)
      }).then(() => {
        this.getList()
        this.$modal.msgSuccess('删除成功')
      }).catch(() => {})
    }
  }
}
</script>
