<template>
  <div class="app-container">
    <el-tabs v-model="activeTab" @tab-click="handleTabClick">
      <!-- ==================== 项目审核 ==================== -->
      <el-tab-pane label="项目审核" name="project">
        <el-form :model="projectQuery" ref="projectQueryForm" size="small" :inline="true" v-show="showSearch" label-width="90px">
          <el-form-item label="审核状态" prop="currentStatus">
            <el-select v-model="projectQuery.currentStatus" placeholder="全部审核状态" clearable>
              <el-option label="乡镇初审" :value="1" />
              <el-option label="县级复审" :value="2" />
              <el-option label="市级终审" :value="3" />
            </el-select>
          </el-form-item>
          <el-form-item label="项目名称" prop="projectName">
            <el-input v-model="projectQuery.projectName" placeholder="请输入项目名称" clearable @keyup.enter.native="handleProjectQuery" />
          </el-form-item>
          <el-form-item>
            <el-button type="primary" icon="el-icon-search" size="mini" @click="handleProjectQuery">搜索</el-button>
            <el-button icon="el-icon-refresh" size="mini" @click="resetProjectQuery">重置</el-button>
          </el-form-item>
        </el-form>

        <el-row :gutter="10" class="mb8">
          <right-toolbar :showSearch.sync="showSearch" @queryTable="getProjectList"></right-toolbar>
        </el-row>

        <el-table v-loading="projectLoading" :data="projectList">
          <el-table-column label="项目名称" align="center" prop="projectName" min-width="160" :show-overflow-tooltip="true" />
          <el-table-column label="非遗类别" align="center" prop="categoryName" width="120" :show-overflow-tooltip="true" />
          <el-table-column label="保护级别" align="center" prop="protectionLevel" width="100">
            <template slot-scope="scope">
              <el-tag :type="levelTagType(scope.row.protectionLevel)" size="small">{{ levelText(scope.row.protectionLevel) }}</el-tag>
            </template>
          </el-table-column>
          <el-table-column label="所属地区" align="center" prop="regionName" width="150" :show-overflow-tooltip="true" />
          <el-table-column label="当前状态" align="center" prop="currentStatus" width="110">
            <template slot-scope="scope">
              <el-tag :type="statusTagType(scope.row.currentStatus)" size="small">{{ statusText(scope.row.currentStatus) }}</el-tag>
            </template>
          </el-table-column>
          <el-table-column label="提交时间" align="center" prop="createTime" width="160">
            <template slot-scope="scope">
              <span>{{ parseTime(scope.row.createTime) }}</span>
            </template>
          </el-table-column>
          <el-table-column label="操作" align="center" width="100" class-name="small-padding fixed-width">
            <template slot-scope="scope">
              <el-button size="mini" type="text" icon="el-icon-s-check" @click="handleProjectAudit(scope.row)">审核</el-button>
            </template>
          </el-table-column>
        </el-table>

        <pagination
          v-show="projectTotal > 0"
          :total="projectTotal"
          :page.sync="projectQuery.pageNum"
          :limit.sync="projectQuery.pageSize"
          @pagination="getProjectList"
        />
      </el-tab-pane>

      <!-- ==================== 传承人审核 ==================== -->
      <el-tab-pane label="传承人审核" name="inheritor">
        <el-form :model="inheritorQuery" ref="inheritorQueryForm" size="small" :inline="true" v-show="showSearch" label-width="90px">
          <el-form-item label="审核状态" prop="auditStatus">
            <el-select v-model="inheritorQuery.auditStatus" placeholder="全部审核状态" clearable>
              <el-option label="乡镇初审" :value="1" />
              <el-option label="县级复审" :value="2" />
              <el-option label="市级终审" :value="3" />
            </el-select>
          </el-form-item>
          <el-form-item label="传承人姓名" prop="name">
            <el-input v-model="inheritorQuery.name" placeholder="请输入传承人姓名" clearable @keyup.enter.native="handleInheritorQuery" />
          </el-form-item>
          <el-form-item>
            <el-button type="primary" icon="el-icon-search" size="mini" @click="handleInheritorQuery">搜索</el-button>
            <el-button icon="el-icon-refresh" size="mini" @click="resetInheritorQuery">重置</el-button>
          </el-form-item>
        </el-form>

        <el-row :gutter="10" class="mb8">
          <right-toolbar :showSearch.sync="showSearch" @queryTable="getInheritorList"></right-toolbar>
        </el-row>

        <el-table v-loading="inheritorLoading" :data="inheritorList">
          <el-table-column label="姓名" align="center" prop="name" min-width="120" :show-overflow-tooltip="true" />
          <el-table-column label="传承人级别" align="center" prop="inheritorLevel" width="110">
            <template slot-scope="scope">
              <el-tag :type="inheritorLevelTagType(scope.row.inheritorLevel)" size="small">{{ inheritorLevelText(scope.row.inheritorLevel) }}</el-tag>
            </template>
          </el-table-column>
          <el-table-column label="关联项目" align="center" prop="projectName" min-width="160" :show-overflow-tooltip="true" />
          <el-table-column label="所属地区" align="center" prop="regionName" width="150" :show-overflow-tooltip="true" />
          <el-table-column label="当前状态" align="center" prop="auditStatus" width="110">
            <template slot-scope="scope">
              <el-tag :type="statusTagType(scope.row.auditStatus)" size="small">{{ statusText(scope.row.auditStatus) }}</el-tag>
            </template>
          </el-table-column>
          <el-table-column label="提交时间" align="center" prop="createTime" width="160">
            <template slot-scope="scope">
              <span>{{ parseTime(scope.row.createTime) }}</span>
            </template>
          </el-table-column>
          <el-table-column label="操作" align="center" width="100" class-name="small-padding fixed-width">
            <template slot-scope="scope">
              <el-button size="mini" type="text" icon="el-icon-s-check" @click="handleInheritorAudit(scope.row)">审核</el-button>
            </template>
          </el-table-column>
        </el-table>

        <pagination
          v-show="inheritorTotal > 0"
          :total="inheritorTotal"
          :page.sync="inheritorQuery.pageNum"
          :limit.sync="inheritorQuery.pageSize"
          @pagination="getInheritorList"
        />
      </el-tab-pane>
    </el-tabs>

    <!-- ==================== 项目审核对话框 ==================== -->
    <el-dialog title="项目审核" :visible.sync="projectAuditOpen" width="780px" append-to-body destroy-on-close>
      <el-descriptions title="项目信息" :column="2" border size="medium" v-if="projectDetail">
        <el-descriptions-item label="项目名称">{{ projectDetail.projectName }}</el-descriptions-item>
        <el-descriptions-item label="项目编号">{{ projectDetail.projectCode }}</el-descriptions-item>
        <el-descriptions-item label="非遗类别">{{ projectDetail.categoryName }}</el-descriptions-item>
        <el-descriptions-item label="保护级别">
          <el-tag :type="levelTagType(projectDetail.protectionLevel)" size="small">{{ levelText(projectDetail.protectionLevel) }}</el-tag>
        </el-descriptions-item>
        <el-descriptions-item label="所属地区">{{ projectDetail.regionName }}</el-descriptions-item>
        <el-descriptions-item label="所属民族">{{ projectDetail.ethnicGroup }}</el-descriptions-item>
        <el-descriptions-item label="当前状态">
          <el-tag :type="statusTagType(projectDetail.currentStatus)" size="small">{{ statusText(projectDetail.currentStatus) }}</el-tag>
        </el-descriptions-item>
        <el-descriptions-item label="提交人">{{ projectDetail.createBy }}</el-descriptions-item>
        <el-descriptions-item label="项目简介" :span="2">{{ projectDetail.description }}</el-descriptions-item>
      </el-descriptions>

      <el-divider content-position="left">审核记录</el-divider>
      <el-timeline v-if="projectAuditRecords.length > 0">
        <el-timeline-item
          v-for="(record, index) in projectAuditRecords"
          :key="index"
          :type="record.auditResult === 1 ? 'success' : 'danger'"
          :timestamp="parseTime(record.auditTime)"
          placement="top"
        >
          <el-card shadow="never" class="audit-record-card">
            <div class="audit-record-header">
              <span class="audit-record-auditor">{{ record.auditorName }}</span>
              <el-tag :type="record.auditResult === 1 ? 'success' : 'danger'" size="mini">
                {{ record.auditResult === 1 ? '通过' : '驳回' }}
              </el-tag>
            </div>
            <div class="audit-record-opinion" v-if="record.auditOpinion">{{ record.auditOpinion }}</div>
          </el-card>
        </el-timeline-item>
      </el-timeline>
      <el-empty v-else description="暂无审核记录" :image-size="60"></el-empty>

      <el-divider content-position="left">审核操作</el-divider>
      <el-form ref="projectAuditForm" :model="projectAuditForm" :rules="auditRules" label-width="90px">
        <el-form-item label="审核结果" prop="auditResult">
          <el-radio-group v-model="projectAuditForm.auditResult">
            <el-radio :label="1">通过</el-radio>
            <el-radio :label="0">驳回</el-radio>
          </el-radio-group>
        </el-form-item>
        <el-form-item label="审核意见" prop="auditOpinion">
          <el-input type="textarea" v-model="projectAuditForm.auditOpinion" :rows="4" placeholder="请输入审核意见（驳回时必填）" />
        </el-form-item>
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button type="primary" :loading="submitLoading" @click="submitProjectAudit">提 交</el-button>
        <el-button @click="projectAuditOpen = false">取 消</el-button>
      </div>
    </el-dialog>

    <!-- ==================== 传承人审核对话框 ==================== -->
    <el-dialog title="传承人审核" :visible.sync="inheritorAuditOpen" width="780px" append-to-body destroy-on-close>
      <el-descriptions title="传承人信息" :column="2" border size="medium" v-if="inheritorDetail">
        <el-descriptions-item label="姓名">{{ inheritorDetail.name }}</el-descriptions-item>
        <el-descriptions-item label="性别">{{ inheritorDetail.gender === '0' || inheritorDetail.gender === 0 ? '男' : '女' }}</el-descriptions-item>
        <el-descriptions-item label="民族">{{ inheritorDetail.ethnicGroup }}</el-descriptions-item>
        <el-descriptions-item label="出生日期">{{ inheritorDetail.birthDate }}</el-descriptions-item>
        <el-descriptions-item label="传承人级别">
          <el-tag :type="inheritorLevelTagType(inheritorDetail.inheritorLevel)" size="small">{{ inheritorLevelText(inheritorDetail.inheritorLevel) }}</el-tag>
        </el-descriptions-item>
        <el-descriptions-item label="关联项目">{{ inheritorDetail.projectName }}</el-descriptions-item>
        <el-descriptions-item label="所属地区">{{ inheritorDetail.regionName }}</el-descriptions-item>
        <el-descriptions-item label="当前状态">
          <el-tag :type="statusTagType(inheritorDetail.auditStatus)" size="small">{{ statusText(inheritorDetail.auditStatus) }}</el-tag>
        </el-descriptions-item>
        <el-descriptions-item label="联系电话">{{ inheritorDetail.phone }}</el-descriptions-item>
        <el-descriptions-item label="工作单位">{{ inheritorDetail.workUnit }}</el-descriptions-item>
        <el-descriptions-item label="传承经历" :span="2">{{ inheritorDetail.inheritanceExperience }}</el-descriptions-item>
        <el-descriptions-item label="技艺特点" :span="2">{{ inheritorDetail.skillFeatures }}</el-descriptions-item>
      </el-descriptions>

      <el-divider content-position="left">审核记录</el-divider>
      <el-timeline v-if="inheritorAuditRecords.length > 0">
        <el-timeline-item
          v-for="(record, index) in inheritorAuditRecords"
          :key="index"
          :type="record.auditResult === 1 ? 'success' : 'danger'"
          :timestamp="parseTime(record.auditTime)"
          placement="top"
        >
          <el-card shadow="never" class="audit-record-card">
            <div class="audit-record-header">
              <span class="audit-record-auditor">{{ record.auditorName }}</span>
              <el-tag :type="record.auditResult === 1 ? 'success' : 'danger'" size="mini">
                {{ record.auditResult === 1 ? '通过' : '驳回' }}
              </el-tag>
            </div>
            <div class="audit-record-opinion" v-if="record.auditOpinion">{{ record.auditOpinion }}</div>
          </el-card>
        </el-timeline-item>
      </el-timeline>
      <el-empty v-else description="暂无审核记录" :image-size="60"></el-empty>

      <el-divider content-position="left">审核操作</el-divider>
      <el-form ref="inheritorAuditForm" :model="inheritorAuditForm" :rules="auditRules" label-width="90px">
        <el-form-item label="审核结果" prop="auditResult">
          <el-radio-group v-model="inheritorAuditForm.auditResult">
            <el-radio :label="1">通过</el-radio>
            <el-radio :label="0">驳回</el-radio>
          </el-radio-group>
        </el-form-item>
        <el-form-item label="审核意见" prop="auditOpinion">
          <el-input type="textarea" v-model="inheritorAuditForm.auditOpinion" :rows="4" placeholder="请输入审核意见（驳回时必填）" />
        </el-form-item>
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button type="primary" :loading="submitLoading" @click="submitInheritorAudit">提 交</el-button>
        <el-button @click="inheritorAuditOpen = false">取 消</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
import { listProject, getProject, auditProject } from "@/api/ich/project";
import { listInheritor, getInheritor, auditInheritor } from "@/api/ich/inheritor";
import { listAuditRecord } from "@/api/ich/audit";

export default {
  name: "IchAudit",
  data() {
    const validateOpinion = (rule, value, callback) => {
      const form = this.activeTab === "project" ? this.projectAuditForm : this.inheritorAuditForm;
      if (form.auditResult === 0 && !value) {
        callback(new Error("驳回时审核意见不能为空"));
      } else {
        callback();
      }
    };
    return {
      activeTab: "project",
      showSearch: true,
      submitLoading: false,

      // 项目审核
      projectLoading: false,
      projectList: [],
      projectTotal: 0,
      projectQuery: {
        pageNum: 1,
        pageSize: 10,
        projectName: undefined,
        currentStatus: undefined
      },
      projectAuditOpen: false,
      projectDetail: null,
      projectAuditRecords: [],
      projectAuditForm: {
        projectId: undefined,
        auditResult: undefined,
        auditOpinion: ""
      },

      // 传承人审核
      inheritorLoading: false,
      inheritorList: [],
      inheritorTotal: 0,
      inheritorQuery: {
        pageNum: 1,
        pageSize: 10,
        name: undefined,
        auditStatus: undefined
      },
      inheritorAuditOpen: false,
      inheritorDetail: null,
      inheritorAuditRecords: [],
      inheritorAuditForm: {
        inheritorId: undefined,
        auditResult: undefined,
        auditOpinion: ""
      },

      // 审核表单校验
      auditRules: {
        auditResult: [
          { required: true, message: "请选择审核结果", trigger: "change" }
        ],
        auditOpinion: [
          { validator: validateOpinion, trigger: "blur" }
        ]
      }
    };
  },
  created() {
    this.getProjectList();
  },
  methods: {
    /** 标签页切换 */
    handleTabClick(tab) {
      if (tab.name === "project" && this.projectList.length === 0) {
        this.getProjectList();
      } else if (tab.name === "inheritor" && this.inheritorList.length === 0) {
        this.getInheritorList();
      }
    },

    // ======================== 状态 / 级别 格式化 ========================

    statusText(status) {
      const map = { 0: "草稿", 1: "乡镇初审", 2: "县级复审", 3: "市级终审", 4: "已发布", "-1": "已驳回" };
      return map[status] || "未知";
    },
    statusTagType(status) {
      const map = { 0: "info", 1: "primary", 2: "primary", 3: "warning", 4: "success", "-1": "danger" };
      return map[status] || "info";
    },
    levelText(level) {
      const map = { "1": "国家级", "2": "自治区级", "3": "市级", "4": "县级" };
      return map[String(level)] || level || "未知";
    },
    levelTagType(level) {
      const map = { "1": "danger", "2": "warning", "3": "", "4": "info" };
      return map[String(level)] || "";
    },
    inheritorLevelText(level) {
      const map = { 1: "国家级", 2: "自治区级", 3: "市级", 4: "县级" };
      return map[level] || level || "未知";
    },
    inheritorLevelTagType(level) {
      const map = { 1: "danger", 2: "warning", 3: "", 4: "info" };
      return map[level] || "info";
    },

    // ======================== 项目审核 ========================

    getProjectList() {
      this.projectLoading = true;
      const params = { ...this.projectQuery };
      if (!params.currentStatus) {
        params["params[currentStatusIn]"] = "1,2,3";
      }
      listProject(params).then(response => {
        this.projectList = response.rows || [];
        this.projectTotal = response.total;
        this.projectLoading = false;
      });
    },
    handleProjectQuery() {
      this.projectQuery.pageNum = 1;
      this.getProjectList();
    },
    resetProjectQuery() {
      this.resetForm("projectQueryForm");
      this.handleProjectQuery();
    },
    handleProjectAudit(row) {
      this.projectAuditForm = { projectId: row.projectId, auditResult: undefined, auditOpinion: "" };
      this.projectDetail = null;
      this.projectAuditRecords = [];
      this.projectAuditOpen = true;

      getProject(row.projectId).then(response => {
        this.projectDetail = response.data;
      });
      listAuditRecord({ businessType: "project", businessId: row.projectId, pageNum: 1, pageSize: 50 }).then(response => {
        this.projectAuditRecords = response.rows || [];
      });
    },
    submitProjectAudit() {
      this.$refs.projectAuditForm.validate(valid => {
        if (valid) {
          this.submitLoading = true;
          auditProject(this.projectAuditForm).then(() => {
            this.$modal.msgSuccess("审核提交成功");
            this.projectAuditOpen = false;
            this.getProjectList();
          }).finally(() => {
            this.submitLoading = false;
          });
        }
      });
    },

    // ======================== 传承人审核 ========================

    getInheritorList() {
      this.inheritorLoading = true;
      const params = {
        pageNum: this.inheritorQuery.pageNum,
        pageSize: this.inheritorQuery.pageSize,
        inheritorName: this.inheritorQuery.name,
        currentStatus: this.inheritorQuery.auditStatus
      };
      if (!params.currentStatus) {
        params["params[currentStatusIn]"] = "1,2,3";
      }
      listInheritor(params).then(response => {
        this.inheritorList = response.rows || [];
        this.inheritorTotal = response.total;
        this.inheritorLoading = false;
      });
    },
    handleInheritorQuery() {
      this.inheritorQuery.pageNum = 1;
      this.getInheritorList();
    },
    resetInheritorQuery() {
      this.resetForm("inheritorQueryForm");
      this.handleInheritorQuery();
    },
    handleInheritorAudit(row) {
      this.inheritorAuditForm = { inheritorId: row.inheritorId, auditResult: undefined, auditOpinion: "" };
      this.inheritorDetail = null;
      this.inheritorAuditRecords = [];
      this.inheritorAuditOpen = true;

      getInheritor(row.inheritorId).then(response => {
        this.inheritorDetail = response.data;
      });
      listAuditRecord({ businessType: "inheritor", businessId: row.inheritorId, pageNum: 1, pageSize: 50 }).then(response => {
        this.inheritorAuditRecords = response.rows || [];
      });
    },
    submitInheritorAudit() {
      this.$refs.inheritorAuditForm.validate(valid => {
        if (valid) {
          this.submitLoading = true;
          auditInheritor(this.inheritorAuditForm).then(() => {
            this.$modal.msgSuccess("审核提交成功");
            this.inheritorAuditOpen = false;
            this.getInheritorList();
          }).finally(() => {
            this.submitLoading = false;
          });
        }
      });
    }
  }
};
</script>

<style scoped>
.audit-record-card {
  padding: 0;
}
.audit-record-card >>> .el-card__body {
  padding: 10px 14px;
}
.audit-record-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 4px;
}
.audit-record-auditor {
  font-weight: 600;
  color: #303133;
}
.audit-record-opinion {
  color: #606266;
  font-size: 13px;
  line-height: 1.6;
}
</style>
