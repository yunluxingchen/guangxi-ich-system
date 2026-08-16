<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="80px">
      <el-form-item label="项目名称" prop="projectName">
        <el-input v-model="queryParams.projectName" placeholder="请输入项目名称" clearable @keyup.enter.native="handleQuery" />
      </el-form-item>
      <el-form-item label="审核状态" prop="currentStatus">
        <el-select v-model="queryParams.currentStatus" placeholder="全部状态" clearable>
          <el-option label="草稿" value="0" />
          <el-option label="审核中" value="1" />
          <el-option label="已发布" value="4" />
          <el-option label="已驳回" value="-1" />
        </el-select>
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="el-icon-search" size="mini" @click="handleQuery">搜索</el-button>
        <el-button icon="el-icon-refresh" size="mini" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button type="primary" plain icon="el-icon-plus" size="mini" @click="handleAdd" v-hasPermi="['ich:project:add']">新增申报</el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList" />
    </el-row>

    <el-table v-loading="loading" :data="projectList">
      <el-table-column label="项目编号" prop="projectNo" width="130" />
      <el-table-column label="项目名称" prop="projectName" min-width="180" show-overflow-tooltip />
      <el-table-column label="非遗类别" width="120" align="center">
        <template slot-scope="scope">{{ categoryMap[scope.row.projectCategory] || scope.row.projectCategory }}</template>
      </el-table-column>
      <el-table-column label="保护级别" width="100" align="center">
        <template slot-scope="scope">
          <el-tag size="small" :type="levelTagType(scope.row.protectionLevel)">{{ levelMap[scope.row.protectionLevel] || scope.row.protectionLevel }}</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="审核状态" width="110" align="center">
        <template slot-scope="scope">
          <el-tag size="small" :type="statusTagType(scope.row.currentStatus)">{{ statusMap[scope.row.currentStatus] || scope.row.currentStatus }}</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="提交时间" prop="submitTime" width="160" align="center" />
      <el-table-column label="操作" width="240" align="center" class-name="small-padding fixed-width">
        <template slot-scope="scope">
          <el-button size="mini" type="text" icon="el-icon-view" @click="handleView(scope.row)">详情</el-button>
          <el-button size="mini" type="text" icon="el-icon-edit" @click="handleEdit(scope.row)"
            v-if="scope.row.currentStatus === '0' || scope.row.currentStatus === '-1'" v-hasPermi="['ich:project:edit']">编辑</el-button>
          <el-button size="mini" type="text" icon="el-icon-s-promotion" @click="handleSubmit(scope.row)"
            v-if="scope.row.currentStatus === '0' || scope.row.currentStatus === '-1'" v-hasPermi="['ich:project:submit']">提交审核</el-button>
          <el-button size="mini" type="text" icon="el-icon-delete" @click="handleDelete(scope.row)"
            v-if="scope.row.currentStatus === '0'" style="color:#f56c6c">删除</el-button>
        </template>
      </el-table-column>
    </el-table>

    <pagination v-show="total > 0" :total="total" :page.sync="queryParams.pageNum" :limit.sync="queryParams.pageSize" @pagination="getList" />

    <!-- 新增/编辑对话框 -->
    <el-dialog :title="dialogTitle" :visible.sync="dialogOpen" width="800px" append-to-body :close-on-click-modal="false">
      <el-form ref="projectForm" :model="form" :rules="rules" label-width="100px">
        <el-row :gutter="20">
          <el-col :span="12">
            <el-form-item label="项目名称" prop="projectName">
              <el-input v-model="form.projectName" placeholder="请输入非遗项目名称" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="项目编号" prop="projectNo">
              <el-input v-model="form.projectNo" placeholder="如 GX-JY-006" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="非遗类别" prop="projectCategory">
              <el-select v-model="form.projectCategory" placeholder="请选择" style="width:100%">
                <el-option v-for="(label, key) in categoryMap" :key="key" :label="label" :value="key" />
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="保护级别" prop="protectionLevel">
              <el-select v-model="form.protectionLevel" placeholder="请选择" style="width:100%">
                <el-option v-for="(label, key) in levelMap" :key="key" :label="label" :value="key" />
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="所属民族" prop="ethnicGroup">
              <el-select v-model="form.ethnicGroup" filterable allow-create placeholder="请选择" style="width:100%">
                <el-option v-for="e in ethnicOptions" :key="e" :label="e" :value="e" />
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="所属地区" prop="regionName">
              <el-input v-model="form.regionName" placeholder="如：广西南宁市" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="地区代码" prop="regionCode">
              <el-input v-model="form.regionCode" placeholder="行政区划代码" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="批次号">
              <el-input v-model="form.batchNo" placeholder="如：第一批" />
            </el-form-item>
          </el-col>
          <el-col :span="24">
            <el-form-item label="项目简介" prop="projectIntro">
              <el-input type="textarea" v-model="form.projectIntro" :rows="3" placeholder="简要介绍该非遗项目" />
            </el-form-item>
          </el-col>
          <el-col :span="24">
            <el-form-item label="历史渊源">
              <el-input type="textarea" v-model="form.historicalOrigin" :rows="3" placeholder="项目历史渊源" />
            </el-form-item>
          </el-col>
          <el-col :span="24">
            <el-form-item label="传承状况">
              <el-input type="textarea" v-model="form.inheritanceStatus" :rows="3" placeholder="当前传承状况" />
            </el-form-item>
          </el-col>
          <el-col :span="24">
            <el-form-item label="保护措施">
              <el-input type="textarea" v-model="form.protectionMeasures" :rows="3" placeholder="已采取或计划的保护措施" />
            </el-form-item>
          </el-col>
          <el-col :span="24">
            <el-divider content-position="left">媒体资源</el-divider>
          </el-col>
          <el-col :span="24">
            <el-form-item label="封面图片">
              <image-upload v-model="form.coverImage" :limit="1" :fileSize="5" :fileType="['jpg', 'jpeg', 'png', 'gif', 'bmp', 'webp']" />
            </el-form-item>
          </el-col>
          <el-col :span="24">
            <el-form-item label="项目图片">
              <image-upload v-model="galleryImages" :limit="10" :fileSize="5" :fileType="['jpg', 'jpeg', 'png', 'gif', 'bmp', 'webp']" />
              <div class="el-upload__tip">支持JPG、PNG等格式，最多上传10张，每张不超过5MB</div>
            </el-form-item>
          </el-col>
          <el-col :span="24">
            <el-form-item label="视频链接">
              <div v-for="(vid, idx) in videoUrls" :key="idx" style="display:flex;gap:8px;margin-bottom:8px;">
                <el-input v-model="videoUrls[idx]" placeholder="请输入视频URL（支持Bilibili等）" style="flex:1" />
                <el-button type="danger" icon="el-icon-delete" circle size="mini" @click="videoUrls.splice(idx, 1)" />
              </div>
              <el-button type="primary" icon="el-icon-plus" size="mini" plain @click="videoUrls.push('')">添加视频链接</el-button>
            </el-form-item>
          </el-col>
        </el-row>
      </el-form>
      <div slot="footer">
        <el-button @click="dialogOpen = false">取 消</el-button>
        <el-button type="info" @click="handleSaveDraft">保存草稿</el-button>
        <el-button type="primary" @click="handleSaveAndSubmit">保存并提交</el-button>
      </div>
    </el-dialog>

    <!-- 详情抽屉 -->
    <el-drawer title="项目详情" :visible.sync="detailOpen" size="55%">
      <div style="padding:20px" v-if="detail">
        <el-descriptions :column="2" border size="small">
          <el-descriptions-item label="项目编号">{{ detail.projectNo }}</el-descriptions-item>
          <el-descriptions-item label="项目名称">{{ detail.projectName }}</el-descriptions-item>
          <el-descriptions-item label="非遗类别">{{ categoryMap[detail.projectCategory] }}</el-descriptions-item>
          <el-descriptions-item label="保护级别">{{ levelMap[detail.protectionLevel] }}</el-descriptions-item>
          <el-descriptions-item label="所属民族">{{ detail.ethnicGroup }}</el-descriptions-item>
          <el-descriptions-item label="所属地区">{{ detail.regionName }}</el-descriptions-item>
          <el-descriptions-item label="批次号">{{ detail.batchNo || '—' }}</el-descriptions-item>
          <el-descriptions-item label="审核状态">
            <el-tag size="small" :type="statusTagType(detail.currentStatus)">{{ statusMap[detail.currentStatus] }}</el-tag>
          </el-descriptions-item>
        </el-descriptions>

        <el-divider content-position="left">项目简介</el-divider>
        <p class="detail-text">{{ detail.projectIntro || '暂无' }}</p>

        <el-divider content-position="left">历史渊源</el-divider>
        <p class="detail-text">{{ detail.historicalOrigin || '暂无' }}</p>

        <el-divider content-position="left">传承状况</el-divider>
        <p class="detail-text">{{ detail.inheritanceStatus || '暂无' }}</p>

        <el-divider content-position="left">保护措施</el-divider>
        <p class="detail-text">{{ detail.protectionMeasures || '暂无' }}</p>

        <el-divider content-position="left">审核记录</el-divider>
        <el-timeline v-if="auditRecords.length > 0">
          <el-timeline-item v-for="r in auditRecords" :key="r.recordId" :timestamp="r.auditTime" placement="top"
            :type="r.auditResult === '1' ? 'success' : 'danger'">
            <span>{{ r.auditName }} — {{ r.auditResult === '1' ? '通过' : '驳回' }}</span>
            <span v-if="r.auditOpinion"> | {{ r.auditOpinion }}</span>
          </el-timeline-item>
        </el-timeline>
        <el-empty v-else description="暂无审核记录" :image-size="60" />
      </div>
    </el-drawer>
  </div>
</template>

<script>
import { listProject, getProject, addProject, updateProject, delProject, submitProject } from '@/api/ich/project'
import request from '@/utils/request'

export default {
  name: 'MyProject',
  data() {
    return {
      loading: false,
      showSearch: true,
      projectList: [],
      total: 0,
      queryParams: { pageNum: 1, pageSize: 10, projectName: '', currentStatus: '' },
      dialogOpen: false,
      dialogTitle: '',
      form: {},
      rules: {
        projectName: [{ required: true, message: '请输入项目名称', trigger: 'blur' }],
        projectNo: [{ required: true, message: '请输入项目编号', trigger: 'blur' }],
        projectCategory: [{ required: true, message: '请选择非遗类别', trigger: 'change' }],
        protectionLevel: [{ required: true, message: '请选择保护级别', trigger: 'change' }],
        regionCode: [{ required: true, message: '请输入地区代码', trigger: 'blur' }],
        projectIntro: [{ required: true, message: '请输入项目简介', trigger: 'blur' }]
      },
      galleryImages: '',
      videoUrls: [],
      detailOpen: false,
      detail: null,
      auditRecords: [],
      categoryMap: { '1':'民间文学','2':'传统音乐','3':'传统舞蹈','4':'传统戏剧','5':'曲艺','6':'传统体育游艺与杂技','7':'传统美术','8':'传统技艺','9':'传统医药','10':'民俗' },
      levelMap: { '1':'国家级','2':'自治区级','3':'市级','4':'县级' },
      statusMap: { '0':'草稿','1':'乡镇初审','2':'县级复审','3':'市级终审','4':'已发布','5':'已归档','-1':'已驳回' },
      ethnicOptions: ['壮族','汉族','瑶族','苗族','侗族','仫佬族','毛南族','京族','水族','彝族','其他']
    }
  },
  created() {
    this.getList().then(() => {
      this.tryOpenFromRouteQuery()
    })
  },
  watch: {
    '$route.query': {
      handler() {
        if (this.$route.query.action === 'add' || this.$route.query.id) {
          this.$nextTick(() => this.tryOpenFromRouteQuery())
        }
      },
      deep: true
    }
  },
  methods: {
    /** 从个人中心跳转：?action=add 打开申报弹窗；?id= 打开编辑 */
    tryOpenFromRouteQuery() {
      const q = this.$route.query || {}
      if (q.action === 'add') {
        this.handleAdd()
        this.$router.replace({ path: this.$route.path, query: {} })
      } else if (q.id) {
        const pid = Number(q.id)
        if (!isNaN(pid)) {
          this.handleEdit({ projectId: pid })
        }
        this.$router.replace({ path: this.$route.path, query: {} })
      }
    },
    getList() {
      this.loading = true
      const params = { ...this.queryParams, submitBy: this.$store.getters.userId }
      return listProject(params).then(res => {
        this.projectList = res.rows
        this.total = res.total
        this.loading = false
      }).catch(() => {
        this.loading = false
        return Promise.resolve()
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
    resetForm(refName) {
      if (this.$refs[refName]) {
        this.$refs[refName].resetFields()
      }
    },
    handleAdd() {
      this.form = { projectNo: '', projectName: '', projectCategory: '', protectionLevel: '', ethnicGroup: '', regionCode: '', regionName: '', batchNo: '', projectIntro: '', historicalOrigin: '', inheritanceStatus: '', protectionMeasures: '', coverImage: '' }
      this.galleryImages = ''
      this.videoUrls = []
      this.dialogTitle = '新增项目申报'
      this.dialogOpen = true
      this.$nextTick(() => { if (this.$refs.projectForm) this.$refs.projectForm.clearValidate() })
    },
    handleEdit(row) {
      getProject(row.projectId).then(res => {
        this.form = res.data
        const mediaList = res.data.mediaList || []
        const imgUrls = mediaList.filter(m => m.resourceType === 'IMAGE' && !m.isCover).map(m => m.fileUrl)
        this.galleryImages = imgUrls.join(',')
        this.videoUrls = mediaList.filter(m => m.resourceType === 'VIDEO').map(m => m.fileUrl)
        this.dialogTitle = '编辑项目'
        this.dialogOpen = true
      })
    },
    buildMediaList() {
      const mediaList = []
      let sortOrder = 1
      if (this.galleryImages) {
        const imgs = this.galleryImages.split(',').filter(u => u.trim())
        for (const url of imgs) {
          const name = url.split('/').pop()
          mediaList.push({
            resourceType: 'IMAGE', resourceName: name, originalName: name,
            fileSuffix: name.split('.').pop() || 'jpg',
            filePath: url, fileUrl: url, isCover: 0,
            sortOrder: sortOrder++, status: '0', delFlag: '0'
          })
        }
      }
      for (const url of this.videoUrls) {
        if (url && url.trim()) {
          mediaList.push({
            resourceType: 'VIDEO', resourceName: '视频资源',
            originalName: '视频资源', fileSuffix: 'mp4',
            filePath: url.trim(), fileUrl: url.trim(), isCover: 0,
            sortOrder: sortOrder++, status: '0', delFlag: '0'
          })
        }
      }
      return mediaList
    },
    handleSaveDraft() {
      this.$refs.projectForm.validate(valid => {
        if (valid) {
          const submitData = { ...this.form }
          submitData.mediaList = this.buildMediaList()
          if (submitData.projectId) {
            updateProject(submitData).then(() => {
              this.$modal.msgSuccess('保存成功')
              this.dialogOpen = false
              this.getList()
            })
          } else {
            addProject(submitData).then(() => {
              this.$modal.msgSuccess('保存成功')
              this.dialogOpen = false
              this.getList()
            })
          }
        }
      })
    },
    handleSaveAndSubmit() {
      this.$refs.projectForm.validate(valid => {
        if (valid) {
          const submitData = { ...this.form }
          submitData.mediaList = this.buildMediaList()
          const save = submitData.projectId ? updateProject(submitData) : addProject(submitData)
          save.then(res => {
            const pid = submitData.projectId || res.data
            return submitProject(pid)
          }).then(() => {
            this.$modal.msgSuccess('提交审核成功')
            this.dialogOpen = false
            this.getList()
          })
        }
      })
    },
    handleSubmit(row) {
      this.$modal.confirm('确认提交"' + row.projectName + '"进行审核？').then(() => {
        return submitProject(row.projectId)
      }).then(() => {
        this.$modal.msgSuccess('提交成功')
        this.getList()
      }).catch(() => {})
    },
    handleDelete(row) {
      this.$modal.confirm('确认删除"' + row.projectName + '"？').then(() => {
        return delProject(row.projectId)
      }).then(() => {
        this.$modal.msgSuccess('删除成功')
        this.getList()
      }).catch(() => {})
    },
    handleView(row) {
      getProject(row.projectId).then(res => {
        this.detail = res.data
        this.detailOpen = true
        request({ url: '/ich/audit/business', method: 'get', params: { businessType: 'PROJECT', businessId: row.projectId } }).then(r => {
          this.auditRecords = r.rows || []
        }).catch(() => { this.auditRecords = [] })
      })
    },
    levelTagType(v) { return { '1':'danger','2':'warning','3':'','4':'info' }[v] || 'info' },
    statusTagType(v) { return { '0':'info','1':'primary','2':'primary','3':'warning','4':'success','5':'','−1':'danger','-1':'danger' }[v] || 'info' }
  }
}
</script>

<style scoped>
.detail-text { color: #606266; font-size: 14px; line-height: 1.8; white-space: pre-wrap; }
</style>
