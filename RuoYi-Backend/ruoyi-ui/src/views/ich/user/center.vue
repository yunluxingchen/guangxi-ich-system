<template>
  <div class="app-container user-center">
    <el-row :gutter="20">
      <!-- 左侧：个人信息 -->
      <el-col :span="8">
        <el-card class="profile-card">
          <div class="profile-header">
            <el-avatar :size="80" :src="user.avatar" icon="el-icon-user-solid" />
            <h3>{{ user.nickName || user.userName }}</h3>
            <el-tag size="small" type="success">{{ user.roles && user.roles.length ? user.roles[0].roleName : '传承人' }}</el-tag>
          </div>
          <el-divider />
          <ul class="profile-info">
            <li><i class="el-icon-user"></i> 用户名：{{ user.userName }}</li>
            <li><i class="el-icon-phone"></i> 手机号：{{ user.phonenumber || '未设置' }}</li>
            <li><i class="el-icon-message"></i> 邮　箱：{{ user.email || '未设置' }}</li>
            <li><i class="el-icon-location"></i> 所属地区：{{ inheritorInfo.regionName || '未设置' }}</li>
            <li><i class="el-icon-time"></i> 注册时间：{{ user.createTime }}</li>
          </ul>
          <el-divider />
          <el-button type="primary" plain size="small" icon="el-icon-edit" @click="handleEditProfile" style="width:100%">编辑个人资料</el-button>
        </el-card>

        <!-- 传承人专属信息 -->
        <el-card class="inheritor-card" v-if="inheritorInfo.inheritorId">
          <div slot="header"><span>传承人信息</span></div>
          <el-descriptions :column="1" size="small" border>
            <el-descriptions-item label="传承人编号">{{ inheritorInfo.inheritorNo }}</el-descriptions-item>
            <el-descriptions-item label="姓　名">{{ inheritorInfo.inheritorName }}</el-descriptions-item>
            <el-descriptions-item label="民　族">{{ inheritorInfo.ethnicGroup }}</el-descriptions-item>
            <el-descriptions-item label="关联项目">{{ inheritorInfo.projectName || '无' }}</el-descriptions-item>
            <el-descriptions-item label="级　别">
              <el-tag size="mini" :type="levelTagType(inheritorInfo.inheritorLevel)">{{ levelFormat(inheritorInfo.inheritorLevel) }}</el-tag>
            </el-descriptions-item>
            <el-descriptions-item label="审核状态">
              <el-tag size="mini" :type="statusTagType(inheritorInfo.currentStatus)">{{ statusFormat(inheritorInfo.currentStatus) }}</el-tag>
            </el-descriptions-item>
          </el-descriptions>
          <el-button v-if="inheritorInfo.currentStatus === '0' || inheritorInfo.currentStatus === '-1'" type="warning" plain size="small" icon="el-icon-s-promotion" @click="handleSubmitInheritor" style="width:100%;margin-top:12px">提交审核</el-button>
          <el-button type="primary" plain size="small" icon="el-icon-edit" @click="handleEditInheritor" style="width:100%;margin-top:8px">编辑传承人信息</el-button>
        </el-card>
      </el-col>

      <!-- 右侧：我的申报 / 活动记录 -->
      <el-col :span="16">
        <el-card>
          <el-tabs v-model="activeTab">
            <!-- 我的项目申报 -->
            <el-tab-pane label="我的项目申报" name="projects">
              <div class="tab-toolbar">
                <el-button type="primary" size="small" icon="el-icon-plus" @click="handleAddProject">新增项目申报</el-button>
                <el-select v-model="projectQuery.currentStatus" placeholder="筛选状态" clearable size="small" style="width:140px;margin-left:10px" @change="getProjectList">
                  <el-option label="全部" value="" />
                  <el-option label="草稿" value="0" />
                  <el-option label="审核中" value="1" />
                  <el-option label="已发布" value="4" />
                  <el-option label="已驳回" value="-1" />
                </el-select>
              </div>
              <el-table v-loading="projectLoading" :data="projectList" size="small" style="margin-top:10px">
                <el-table-column label="项目编号" prop="projectNo" width="130" />
                <el-table-column label="项目名称" prop="projectName" min-width="160" show-overflow-tooltip />
                <el-table-column label="类别" width="100">
                  <template slot-scope="scope">{{ categoryFormat(scope.row.projectCategory) }}</template>
                </el-table-column>
                <el-table-column label="级别" width="90">
                  <template slot-scope="scope">
                    <el-tag size="mini" :type="levelTagType(scope.row.protectionLevel)">{{ levelFormat(scope.row.protectionLevel) }}</el-tag>
                  </template>
                </el-table-column>
                <el-table-column label="审核状态" width="100" align="center">
                  <template slot-scope="scope">
                    <el-tag size="mini" :type="statusTagType(scope.row.currentStatus)">{{ statusFormat(scope.row.currentStatus) }}</el-tag>
                  </template>
                </el-table-column>
                <el-table-column label="提交时间" prop="submitTime" width="155" />
                <el-table-column label="操作" width="180" align="center">
                  <template slot-scope="scope">
                    <el-button size="mini" type="text" icon="el-icon-view" @click="handleViewProject(scope.row)">详情</el-button>
                    <el-button v-if="scope.row.currentStatus === '0' || scope.row.currentStatus === '-1'" size="mini" type="text" icon="el-icon-edit" @click="handleEditProject(scope.row)">编辑</el-button>
                    <el-button v-if="scope.row.currentStatus === '0' || scope.row.currentStatus === '-1'" size="mini" type="text" icon="el-icon-s-promotion" @click="handleSubmitProject(scope.row)">提交</el-button>
                  </template>
                </el-table-column>
              </el-table>
              <pagination v-show="projectTotal > 0" :total="projectTotal" :page.sync="projectQuery.pageNum" :limit.sync="projectQuery.pageSize" @pagination="getProjectList" />
            </el-tab-pane>

            <!-- 我的活动记录 -->
            <el-tab-pane label="我的活动" name="activities">
              <el-table v-loading="activityLoading" :data="activityList" size="small">
                <el-table-column label="活动名称" prop="activityName" min-width="180" show-overflow-tooltip />
                <el-table-column label="报名人" prop="signupName" width="100" />
                <el-table-column label="联系电话" prop="signupPhone" width="120" />
                <el-table-column label="报名时间" prop="createTime" width="155" />
                <el-table-column label="状态" width="90" align="center">
                  <template slot-scope="scope">
                    <el-tag size="mini" :type="signupStatusType(scope.row.status)">{{ signupStatusFormat(scope.row.status) }}</el-tag>
                  </template>
                </el-table-column>
                <el-table-column label="签到时间" prop="checkInTime" width="155">
                  <template slot-scope="scope">{{ scope.row.checkInTime || '—' }}</template>
                </el-table-column>
              </el-table>
              <pagination v-show="activityTotal > 0" :total="activityTotal" :page.sync="activityQuery.pageNum" :limit.sync="activityQuery.pageSize" @pagination="getActivityList" />
            </el-tab-pane>

            <!-- 审核记录 -->
            <el-tab-pane label="审核记录" name="audit">
              <el-timeline>
                <el-timeline-item v-for="item in auditRecords" :key="item.recordId" :timestamp="item.auditTime" placement="top"
                  :type="item.auditResult === '1' ? 'success' : 'danger'">
                  <el-card shadow="never" class="audit-timeline-card">
                    <div class="audit-title">
                      <span>{{ item.businessName }}</span>
                      <el-tag size="mini" :type="item.auditResult === '1' ? 'success' : 'danger'">{{ item.auditResult === '1' ? '通过' : '驳回' }}</el-tag>
                    </div>
                    <div class="audit-detail">{{ item.fromStatus ? statusFormat(item.fromStatus) : '' }} → {{ statusFormat(item.toStatus) }}</div>
                    <div class="audit-opinion" v-if="item.auditOpinion">审核意见：{{ item.auditOpinion }}</div>
                    <div class="audit-by">审核人：{{ item.auditName }}</div>
                  </el-card>
                </el-timeline-item>
                <el-empty v-if="auditRecords.length === 0" description="暂无审核记录" />
              </el-timeline>
            </el-tab-pane>
          </el-tabs>
        </el-card>
      </el-col>
    </el-row>

    <!-- 编辑个人资料对话框 -->
    <el-dialog title="编辑个人资料" :visible.sync="profileOpen" width="500px" append-to-body>
      <el-form ref="profileForm" :model="profileForm" :rules="profileRules" label-width="80px">
        <el-form-item label="昵称" prop="nickName">
          <el-input v-model="profileForm.nickName" />
        </el-form-item>
        <el-form-item label="手机号" prop="phonenumber">
          <el-input v-model="profileForm.phonenumber" maxlength="11" />
        </el-form-item>
        <el-form-item label="邮箱" prop="email">
          <el-input v-model="profileForm.email" />
        </el-form-item>
      </el-form>
      <div slot="footer">
        <el-button @click="profileOpen = false">取消</el-button>
        <el-button type="primary" @click="submitProfile">保存</el-button>
      </div>
    </el-dialog>

    <!-- 编辑传承人信息对话框 -->
    <el-dialog title="编辑传承人信息" :visible.sync="inheritorOpen" width="700px" append-to-body>
      <el-form ref="inheritorForm" :model="inheritorForm" :rules="inheritorRules" label-width="100px">
        <el-row :gutter="20">
          <el-col :span="12">
            <el-form-item label="姓名" prop="inheritorName">
              <el-input v-model="inheritorForm.inheritorName" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="性别" prop="gender">
              <el-radio-group v-model="inheritorForm.gender">
                <el-radio label="0">男</el-radio>
                <el-radio label="1">女</el-radio>
              </el-radio-group>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="出生日期" prop="birthDate">
              <el-date-picker v-model="inheritorForm.birthDate" type="date" value-format="yyyy-MM-dd" style="width:100%" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="民族" prop="ethnicGroup">
              <el-select v-model="inheritorForm.ethnicGroup" style="width:100%">
                <el-option v-for="e in ethnicOptions" :key="e" :label="e" :value="e" />
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="学历" prop="education">
              <el-input v-model="inheritorForm.education" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="联系电话" prop="phone">
              <el-input v-model="inheritorForm.phone" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="邮箱" prop="email">
              <el-input v-model="inheritorForm.email" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="工作单位">
              <el-input v-model="inheritorForm.workUnit" />
            </el-form-item>
          </el-col>
          <el-col :span="24">
            <el-form-item label="详细地址">
              <el-input v-model="inheritorForm.address" />
            </el-form-item>
          </el-col>
          <el-col :span="24">
            <el-form-item label="传承经历">
              <el-input type="textarea" v-model="inheritorForm.inheritanceStory" :rows="3" />
            </el-form-item>
          </el-col>
          <el-col :span="24">
            <el-form-item label="技艺特点">
              <el-input type="textarea" v-model="inheritorForm.artSkills" :rows="3" />
            </el-form-item>
          </el-col>
          <el-col :span="24">
            <el-form-item label="获得荣誉">
              <el-input type="textarea" v-model="inheritorForm.honors" :rows="3" />
            </el-form-item>
          </el-col>
        </el-row>
      </el-form>
      <div slot="footer">
        <el-button @click="inheritorOpen = false">取消</el-button>
        <el-button type="primary" @click="submitInheritorForm">保存</el-button>
      </div>
    </el-dialog>

    <!-- 项目详情抽屉 -->
    <el-drawer title="项目详情" :visible.sync="projectDetailOpen" size="50%">
      <div style="padding:20px" v-if="projectDetail">
        <el-descriptions :column="2" border size="small">
          <el-descriptions-item label="项目编号">{{ projectDetail.projectNo }}</el-descriptions-item>
          <el-descriptions-item label="项目名称">{{ projectDetail.projectName }}</el-descriptions-item>
          <el-descriptions-item label="非遗类别">{{ categoryFormat(projectDetail.projectCategory) }}</el-descriptions-item>
          <el-descriptions-item label="保护级别">{{ levelFormat(projectDetail.protectionLevel) }}</el-descriptions-item>
          <el-descriptions-item label="所属民族">{{ projectDetail.ethnicGroup }}</el-descriptions-item>
          <el-descriptions-item label="所属地区">{{ projectDetail.regionName }}</el-descriptions-item>
          <el-descriptions-item label="审核状态">
            <el-tag size="mini" :type="statusTagType(projectDetail.currentStatus)">{{ statusFormat(projectDetail.currentStatus) }}</el-tag>
          </el-descriptions-item>
          <el-descriptions-item label="浏览次数">{{ projectDetail.viewCount }}</el-descriptions-item>
        </el-descriptions>
        <el-divider content-position="left">项目简介</el-divider>
        <p>{{ projectDetail.projectIntro || '暂无' }}</p>
        <el-divider content-position="left">历史渊源</el-divider>
        <p>{{ projectDetail.historicalOrigin || '暂无' }}</p>
        <el-divider content-position="left">审核记录</el-divider>
        <el-timeline v-if="projectDetail.auditRecords && projectDetail.auditRecords.length">
          <el-timeline-item v-for="r in projectDetail.auditRecords" :key="r.recordId" :timestamp="r.auditTime" placement="top"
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
import { getUserProfile, updateUserProfile } from '@/api/system/user'
import { listProject, getProject, submitProject } from '@/api/ich/project'
import { updateInheritor, submitInheritor } from '@/api/ich/inheritor'
import request from '@/utils/request'

export default {
  name: 'UserCenter',
  data() {
    return {
      activeTab: 'projects',
      user: {},
      inheritorInfo: {},
      // 项目
      projectLoading: false,
      projectList: [],
      projectTotal: 0,
      projectQuery: { pageNum: 1, pageSize: 10, currentStatus: '' },
      // 活动
      activityLoading: false,
      activityList: [],
      activityTotal: 0,
      activityQuery: { pageNum: 1, pageSize: 10 },
      // 审核记录
      auditRecords: [],
      // 对话框
      profileOpen: false,
      profileForm: {},
      profileRules: {
        nickName: [{ required: true, message: '请输入昵称', trigger: 'blur' }],
        phonenumber: [{ pattern: /^1[3-9]\d{9}$/, message: '请输入正确手机号', trigger: 'blur' }]
      },
      inheritorOpen: false,
      inheritorForm: {},
      inheritorRules: {
        inheritorName: [{ required: true, message: '请输入姓名', trigger: 'blur' }]
      },
      projectDetailOpen: false,
      projectDetail: null,
      ethnicOptions: ['壮族','汉族','瑶族','苗族','侗族','仫佬族','毛南族','京族','水族','彝族','其他'],
      categoryMap: { '1':'民间文学','2':'传统音乐','3':'传统舞蹈','4':'传统戏剧','5':'曲艺','6':'传统体育游艺与杂技','7':'传统美术','8':'传统技艺','9':'传统医药','10':'民俗' },
      levelMap: { '1':'国家级','2':'自治区级','3':'市级','4':'县级' },
      statusMap: { '0':'草稿','1':'乡镇初审','2':'县级复审','3':'市级终审','4':'已发布','5':'已归档','-1':'已驳回' }
    }
  },
  created() {
    this.loadUserInfo()
    this.getProjectList()
  },
  methods: {
    loadUserInfo() {
      getUserProfile().then(res => {
        this.user = res.data
        if (this.user.userId) {
          request({ url: '/ich/inheritor/my', method: 'get' }).then(r => {
            this.inheritorInfo = r.data || {}
          }).catch(() => {
            this.inheritorInfo = {}
          })
          this.getAuditRecords()
          this.getActivityList()
        }
      })
    },
    getProjectList() {
      this.projectLoading = true
      const params = { ...this.projectQuery }
      const uid = this.$store.getters.userId
      if (uid) {
        params.submitBy = uid
      }
      listProject(params).then(res => {
        this.projectList = res.rows
        this.projectTotal = res.total
        this.projectLoading = false
      }).catch(() => { this.projectLoading = false })
    },
    getActivityList() {
      this.activityLoading = true
      request({ url: '/ich/activity/signup/my', method: 'get', params: this.activityQuery }).catch(() => {
        this.activityLoading = false
        this.activityList = []
      }).then(res => {
        if (res && res.rows) {
          this.activityList = res.rows
          this.activityTotal = res.total
        }
        this.activityLoading = false
      })
    },
    getAuditRecords() {
      request({ url: '/ich/audit/my', method: 'get' }).then(res => {
        this.auditRecords = res.data || []
      }).catch(() => {})
    },
    handleViewProject(row) {
      getProject(row.projectId).then(res => {
        this.projectDetail = res.data
        this.projectDetailOpen = true
      })
    },
    handleEditProject(row) {
      // 传承人工作台「我的项目」页，与菜单 sys_menu path 一致；勿跳 /ich/project（非遗管理员菜单，传承人侧无路由会 404）
      this.$router.push({ path: '/workspace/myproject', query: { id: String(row.projectId) } })
    },
    handleAddProject() {
      this.$router.push({ path: '/workspace/myproject', query: { action: 'add' } })
    },
    handleSubmitProject(row) {
      this.$modal.confirm('确认提交项目"' + row.projectName + '"进行审核？').then(() => {
        return submitProject(row.projectId)
      }).then(() => {
        this.$modal.msgSuccess('提交成功')
        this.getProjectList()
      }).catch(() => {})
    },
    handleSubmitInheritor() {
      this.$modal.confirm('确认提交传承人信息进行审核？').then(() => {
        return submitInheritor(this.inheritorInfo.inheritorId)
      }).then(() => {
        this.$modal.msgSuccess('提交成功')
        this.loadUserInfo()
      }).catch(() => {})
    },
    handleEditProfile() {
      this.profileForm = { nickName: this.user.nickName, phonenumber: this.user.phonenumber, email: this.user.email }
      this.profileOpen = true
    },
    submitProfile() {
      this.$refs.profileForm.validate(valid => {
        if (valid) {
          updateUserProfile(this.profileForm).then(() => {
            this.$modal.msgSuccess('修改成功')
            this.profileOpen = false
            this.loadUserInfo()
          })
        }
      })
    },
    handleEditInheritor() {
      this.inheritorForm = { ...this.inheritorInfo }
      this.inheritorOpen = true
    },
    submitInheritorForm() {
      this.$refs.inheritorForm.validate(valid => {
        if (valid) {
          updateInheritor(this.inheritorForm).then(() => {
            this.$modal.msgSuccess('保存成功')
            this.inheritorOpen = false
            this.loadUserInfo()
          })
        }
      })
    },
    categoryFormat(v) { return this.categoryMap[v] || v },
    levelFormat(v) { return this.levelMap[v] || v },
    statusFormat(v) { return this.statusMap[v] || v },
    levelTagType(v) { return { '1':'danger','2':'warning','3':'','4':'info' }[v] || 'info' },
    statusTagType(v) { return { '0':'info','1':'primary','2':'primary','3':'warning','4':'success','5':'','−1':'danger','-1':'danger' }[v] || 'info' },
    signupStatusFormat(v) { return { '0':'待确认','1':'已确认','2':'已取消','3':'已拒绝' }[v] || v },
    signupStatusType(v) { return { '0':'warning','1':'success','2':'info','3':'danger' }[v] || 'info' }
  }
}
</script>

<style scoped>
.user-center { padding: 10px; }
.profile-card { margin-bottom: 16px; }
.profile-header { text-align: center; padding: 20px 0 10px; }
.profile-header h3 { margin: 10px 0 6px; font-size: 18px; }
.profile-info { list-style: none; padding: 0; margin: 0; }
.profile-info li { padding: 8px 0; color: #606266; font-size: 14px; border-bottom: 1px solid #f2f6fc; }
.profile-info li i { margin-right: 8px; color: #409eff; width: 16px; }
.inheritor-card { margin-bottom: 16px; }
.tab-toolbar { display: flex; align-items: center; }
.audit-timeline-card { padding: 0; }
.audit-title { display: flex; justify-content: space-between; align-items: center; margin-bottom: 4px; font-weight: 600; }
.audit-detail { font-size: 13px; color: #909399; margin-bottom: 4px; }
.audit-opinion { font-size: 13px; color: #606266; margin-bottom: 4px; }
.audit-by { font-size: 12px; color: #c0c4cc; }
</style>
