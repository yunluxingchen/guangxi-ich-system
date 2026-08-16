<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryRef" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="项目名称" prop="projectName">
        <el-input
          v-model="queryParams.projectName"
          placeholder="请输入项目名称"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="非遗类别" prop="projectCategory">
        <el-select v-model="queryParams.projectCategory" placeholder="请选择非遗类别" clearable>
          <el-option
            v-for="dict in ich_category"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="保护级别" prop="protectionLevel">
        <el-select v-model="queryParams.protectionLevel" placeholder="请选择保护级别" clearable>
          <el-option
            v-for="dict in ich_protection_level"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="所属地区" prop="regionCode">
        <el-cascader
          v-model="regionCodeArray"
          :options="regionOptions"
          :props="{ value: 'code', label: 'name', children: 'children' }"
          placeholder="请选择所属地区"
          clearable
          @change="handleRegionChange"
        />
      </el-form-item>
      <el-form-item label="所属民族" prop="ethnicGroup">
        <el-select v-model="queryParams.ethnicGroup" placeholder="请选择所属民族" clearable>
          <el-option
            v-for="dict in ich_ethnic_group"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="审核状态" prop="currentStatus">
        <el-select v-model="queryParams.currentStatus" placeholder="请选择审核状态" clearable>
          <el-option
            v-for="dict in ich_audit_status"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="Search" @click="handleQuery">搜索</el-button>
        <el-button icon="Refresh" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button
          type="primary"
          plain
          icon="Plus"
          @click="handleAdd"
          v-hasPermi="['ich:project:add']"
        >新增</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="success"
          plain
          icon="Edit"
          :disabled="single"
          @click="handleUpdate"
          v-hasPermi="['ich:project:edit']"
        >修改</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="danger"
          plain
          icon="Delete"
          :disabled="multiple"
          @click="handleDelete"
          v-hasPermi="['ich:project:remove']"
        >删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="Download"
          @click="handleExport"
          v-hasPermi="['ich:project:export']"
        >导出</el-button>
      </el-col>
      <right-toolbar v-model:showSearch="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="projectList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="项目编号" align="center" prop="projectNo" width="120" />
      <el-table-column label="项目名称" align="center" prop="projectName" :show-overflow-tooltip="true" />
      <el-table-column label="非遗类别" align="center" prop="projectCategory" width="100">
        <template #default="scope">
          <dict-tag :options="ich_category" :value="scope.row.projectCategory"/>
        </template>
      </el-table-column>
      <el-table-column label="保护级别" align="center" prop="protectionLevel" width="100">
        <template #default="scope">
          <dict-tag :options="ich_protection_level" :value="scope.row.protectionLevel"/>
        </template>
      </el-table-column>
      <el-table-column label="所属地区" align="center" prop="regionName" width="120" />
      <el-table-column label="所属民族" align="center" prop="ethnicGroup" width="100">
        <template #default="scope">
          <dict-tag :options="ich_ethnic_group" :value="scope.row.ethnicGroup"/>
        </template>
      </el-table-column>
      <el-table-column label="审核状态" align="center" prop="currentStatus" width="100">
        <template #default="scope">
          <dict-tag :options="ich_audit_status" :value="scope.row.currentStatus"/>
        </template>
      </el-table-column>
      <el-table-column label="浏览次数" align="center" prop="viewCount" width="80" />
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width" width="200">
        <template #default="scope">
          <el-button link type="primary" icon="View" @click="handleView(scope.row)" v-hasPermi="['ich:project:query']">查看</el-button>
          <el-button link type="primary" icon="Edit" @click="handleUpdate(scope.row)" v-hasPermi="['ich:project:edit']">修改</el-button>
          <el-button 
            v-if="scope.row.currentStatus === '0' || scope.row.currentStatus === '-1'" 
            link type="primary" 
            icon="Promotion" 
            @click="handleSubmit(scope.row)" 
            v-hasPermi="['ich:project:submit']"
          >提交</el-button>
          <el-button 
            v-if="scope.row.currentStatus !== '0' && scope.row.currentStatus !== '-1' && scope.row.currentStatus !== '4' && scope.row.currentStatus !== '5'" 
            link type="success" 
            icon="Check" 
            @click="handleAudit(scope.row)" 
            v-hasPermi="['ich:project:audit']"
          >审核</el-button>
          <el-button link type="danger" icon="Delete" @click="handleDelete(scope.row)" v-hasPermi="['ich:project:remove']">删除</el-button>
        </template>
      </el-table-column>
    </el-table>

    <pagination
      v-show="total > 0"
      :total="total"
      v-model:page="queryParams.pageNum"
      v-model:limit="queryParams.pageSize"
      @pagination="getList"
    />

    <!-- 添加或修改非遗项目对话框 -->
    <el-dialog :title="title" v-model="open" width="900px" append-to-body>
      <el-form ref="projectRef" :model="form" :rules="rules" label-width="100px">
        <el-row>
          <el-col :span="12">
            <el-form-item label="项目名称" prop="projectName">
              <el-input v-model="form.projectName" placeholder="请输入项目名称" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="非遗类别" prop="projectCategory">
              <el-select v-model="form.projectCategory" placeholder="请选择非遗类别" style="width: 100%">
                <el-option
                  v-for="dict in ich_category"
                  :key="dict.value"
                  :label="dict.label"
                  :value="dict.value"
                />
              </el-select>
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="12">
            <el-form-item label="保护级别" prop="protectionLevel">
              <el-select v-model="form.protectionLevel" placeholder="请选择保护级别" style="width: 100%">
                <el-option
                  v-for="dict in ich_protection_level"
                  :key="dict.value"
                  :label="dict.label"
                  :value="dict.value"
                />
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="批次号" prop="batchNo">
              <el-input v-model="form.batchNo" placeholder="请输入批次号，如：第五批" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="12">
            <el-form-item label="所属地区" prop="regionCode">
              <el-cascader
                v-model="formRegionCodeArray"
                :options="regionOptions"
                :props="{ value: 'code', label: 'name', children: 'children' }"
                placeholder="请选择所属地区"
                style="width: 100%"
                @change="handleFormRegionChange"
              />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="所属民族" prop="ethnicGroup">
              <el-select v-model="form.ethnicGroup" placeholder="请选择所属民族" style="width: 100%">
                <el-option
                  v-for="dict in ich_ethnic_group"
                  :key="dict.value"
                  :label="dict.label"
                  :value="dict.value"
                />
              </el-select>
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="12">
            <el-form-item label="纹样类型" prop="patternType">
              <el-select v-model="form.patternType" placeholder="请选择纹样类型" style="width: 100%">
                <el-option
                  v-for="dict in ich_pattern_type"
                  :key="dict.value"
                  :label="dict.label"
                  :value="dict.value"
                />
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="封面图片">
              <image-upload v-model="form.coverImage" :limit="1" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-form-item label="项目简介" prop="projectIntro">
          <el-input v-model="form.projectIntro" type="textarea" :rows="3" placeholder="请输入项目简介" />
        </el-form-item>
        <el-form-item label="项目内容" prop="projectContent">
          <editor v-model="form.projectContent" :min-height="192" />
        </el-form-item>
        <el-form-item label="历史渊源" prop="historicalOrigin">
          <el-input v-model="form.historicalOrigin" type="textarea" :rows="3" placeholder="请输入历史渊源" />
        </el-form-item>
        <el-form-item label="传承状况" prop="inheritanceStatus">
          <el-input v-model="form.inheritanceStatus" type="textarea" :rows="3" placeholder="请输入传承状况" />
        </el-form-item>
        <el-form-item label="保护措施" prop="protectionMeasures">
          <el-input v-model="form.protectionMeasures" type="textarea" :rows="3" placeholder="请输入保护措施" />
        </el-form-item>
        <el-form-item label="多媒体资源">
          <file-upload v-model="form.mediaList" :file-type="['jpg', 'jpeg', 'png', 'gif', 'mp4', 'mp3', 'wav']" />
        </el-form-item>
      </el-form>
      <template #footer>
        <div class="dialog-footer">
          <el-button type="primary" @click="submitForm">确 定</el-button>
          <el-button @click="cancel">取 消</el-button>
        </div>
      </template>
    </el-dialog>

    <!-- 项目详情对话框 -->
    <el-dialog title="项目详情" v-model="viewOpen" width="800px" append-to-body>
      <el-descriptions :column="2" border>
        <el-descriptions-item label="项目编号">{{ viewForm.projectNo }}</el-descriptions-item>
        <el-descriptions-item label="项目名称">{{ viewForm.projectName }}</el-descriptions-item>
        <el-descriptions-item label="非遗类别">
          <dict-tag :options="ich_category" :value="viewForm.projectCategory"/>
        </el-descriptions-item>
        <el-descriptions-item label="保护级别">
          <dict-tag :options="ich_protection_level" :value="viewForm.protectionLevel"/>
        </el-descriptions-item>
        <el-descriptions-item label="所属地区">{{ viewForm.regionName }}</el-descriptions-item>
        <el-descriptions-item label="所属民族">
          <dict-tag :options="ich_ethnic_group" :value="viewForm.ethnicGroup"/>
        </el-descriptions-item>
        <el-descriptions-item label="纹样类型">
          <dict-tag :options="ich_pattern_type" :value="viewForm.patternType"/>
        </el-descriptions-item>
        <el-descriptions-item label="浏览次数">{{ viewForm.viewCount }}</el-descriptions-item>
        <el-descriptions-item label="审核状态">
          <dict-tag :options="ich_audit_status" :value="viewForm.currentStatus"/>
        </el-descriptions-item>
        <el-descriptions-item label="提交时间">{{ parseTime(viewForm.submitTime) }}</el-descriptions-item>
      </el-descriptions>
      <div style="margin-top: 20px;">
        <h4>项目简介</h4>
        <p>{{ viewForm.projectIntro }}</p>
      </div>
      <div v-if="viewForm.historicalOrigin" style="margin-top: 20px;">
        <h4>历史渊源</h4>
        <p>{{ viewForm.historicalOrigin }}</p>
      </div>
      <div v-if="viewForm.inheritanceStatus" style="margin-top: 20px;">
        <h4>传承状况</h4>
        <p>{{ viewForm.inheritanceStatus }}</p>
      </div>
      <div v-if="viewForm.protectionMeasures" style="margin-top: 20px;">
        <h4>保护措施</h4>
        <p>{{ viewForm.protectionMeasures }}</p>
      </div>
      <div v-if="viewForm.auditRecords && viewForm.auditRecords.length > 0" style="margin-top: 20px;">
        <h4>审核记录</h4>
        <el-timeline>
          <el-timeline-item
            v-for="(record, index) in viewForm.auditRecords"
            :key="index"
            :type="record.auditResult === '1' ? 'success' : 'danger'"
            :timestamp="parseTime(record.auditTime)"
          >
            {{ record.auditName }} - {{ record.auditOpinion }}
            <el-tag :type="record.auditResult === '1' ? 'success' : 'danger'" size="small">
              {{ record.auditResult === '1' ? '通过' : '驳回' }}
            </el-tag>
          </el-timeline-item>
        </el-timeline>
      </div>
    </el-dialog>

    <!-- 审核对话框 -->
    <el-dialog title="项目审核" v-model="auditOpen" width="500px" append-to-body>
      <el-form ref="auditRef" :model="auditForm" :rules="auditRules" label-width="80px">
        <el-form-item label="项目名称">
          <span>{{ auditForm.projectName }}</span>
        </el-form-item>
        <el-form-item label="当前状态">
          <dict-tag :options="ich_audit_status" :value="auditForm.currentStatus"/>
        </el-form-item>
        <el-form-item label="审核结果" prop="auditResult">
          <el-radio-group v-model="auditForm.auditResult">
            <el-radio label="1">通过</el-radio>
            <el-radio label="0">驳回</el-radio>
          </el-radio-group>
        </el-form-item>
        <el-form-item label="审核意见" prop="auditOpinion">
          <el-input v-model="auditForm.auditOpinion" type="textarea" :rows="4" placeholder="请输入审核意见" />
        </el-form-item>
      </el-form>
      <template #footer>
        <div class="dialog-footer">
          <el-button type="primary" @click="submitAudit">确 定</el-button>
          <el-button @click="auditOpen = false">取 消</el-button>
        </div>
      </template>
    </el-dialog>
  </div>
</template>

<script setup name="IchProject">
import { listProject, getProject, delProject, addProject, updateProject, submitProject, auditProject } from "@/api/ich/project";

const { proxy } = getCurrentInstance();
const { ich_category, ich_protection_level, ich_ethnic_group, ich_pattern_type, ich_audit_status } = proxy.useDict('ich_category', 'ich_protection_level', 'ich_ethnic_group', 'ich_pattern_type', 'ich_audit_status');

const projectList = ref([]);
const open = ref(false);
const viewOpen = ref(false);
const auditOpen = ref(false);
const loading = ref(true);
const showSearch = ref(true);
const ids = ref([]);
const single = ref(true);
const multiple = ref(true);
const total = ref(0);
const title = ref("");
const regionCodeArray = ref([]);
const formRegionCodeArray = ref([]);

// 广西行政区划数据（简化版）
const regionOptions = ref([
  {
    code: '450000',
    name: '广西壮族自治区',
    children: [
      { code: '450100', name: '南宁市' },
      { code: '450200', name: '柳州市' },
      { code: '450300', name: '桂林市' },
      { code: '450400', name: '梧州市' },
      { code: '450500', name: '北海市' },
      { code: '450600', name: '防城港市' },
      { code: '450700', name: '钦州市' },
      { code: '450800', name: '贵港市' },
      { code: '450900', name: '玉林市' },
      { code: '451000', name: '百色市' },
      { code: '451100', name: '贺州市' },
      { code: '451200', name: '河池市' },
      { code: '451300', name: '来宾市' },
      { code: '451400', name: '崇左市' }
    ]
  }
]);

const data = reactive({
  form: {},
  viewForm: {},
  auditForm: {},
  queryParams: {
    pageNum: 1,
    pageSize: 10,
    projectName: null,
    projectCategory: null,
    protectionLevel: null,
    regionCode: null,
    ethnicGroup: null,
    currentStatus: null
  },
  rules: {
    projectName: [{ required: true, message: "项目名称不能为空", trigger: "blur" }],
    projectCategory: [{ required: true, message: "非遗类别不能为空", trigger: "change" }],
    protectionLevel: [{ required: true, message: "保护级别不能为空", trigger: "change" }],
    regionCode: [{ required: true, message: "所属地区不能为空", trigger: "change" }],
    projectIntro: [{ required: true, message: "项目简介不能为空", trigger: "blur" }]
  },
  auditRules: {
    auditResult: [{ required: true, message: "请选择审核结果", trigger: "change" }],
    auditOpinion: [{ required: true, message: "请输入审核意见", trigger: "blur" }]
  }
});

const { queryParams, form, viewForm, auditForm, rules, auditRules } = toRefs(data);

/** 查询非遗项目列表 */
function getList() {
  loading.value = true;
  listProject(queryParams.value).then(response => {
    projectList.value = response.rows;
    total.value = response.total;
    loading.value = false;
  });
}

/** 取消按钮 */
function cancel() {
  open.value = false;
  reset();
}

/** 表单重置 */
function reset() {
  form.value = {
    projectId: null,
    projectName: null,
    projectCategory: null,
    protectionLevel: null,
    batchNo: null,
    regionCode: null,
    regionName: null,
    ethnicGroup: null,
    patternType: null,
    projectIntro: null,
    projectContent: null,
    protectionMeasures: null,
    inheritanceStatus: null,
    historicalOrigin: null,
    coverImage: null,
    mediaList: []
  };
  formRegionCodeArray.value = [];
  proxy.resetForm("projectRef");
}

/** 搜索按钮操作 */
function handleQuery() {
  queryParams.value.pageNum = 1;
  getList();
}

/** 重置按钮操作 */
function resetQuery() {
  regionCodeArray.value = [];
  proxy.resetForm("queryRef");
  handleQuery();
}

/** 多选框选中数据 */
function handleSelectionChange(selection) {
  ids.value = selection.map(item => item.projectId);
  single.value = selection.length !== 1;
  multiple.value = !selection.length;
}

/** 新增按钮操作 */
function handleAdd() {
  reset();
  open.value = true;
  title.value = "添加非遗项目";
}

/** 修改按钮操作 */
function handleUpdate(row) {
  reset();
  const projectId = row.projectId || ids.value;
  getProject(projectId).then(response => {
    form.value = response.data;
    if (form.value.regionCode) {
      formRegionCodeArray.value = ['450000', form.value.regionCode];
    }
    open.value = true;
    title.value = "修改非遗项目";
  });
}

/** 查看按钮操作 */
function handleView(row) {
  getProject(row.projectId).then(response => {
    viewForm.value = response.data;
    viewOpen.value = true;
  });
}

/** 提交按钮 */
function submitForm() {
  proxy.$refs["projectRef"].validate(valid => {
    if (valid) {
      if (form.value.projectId != null) {
        updateProject(form.value).then(response => {
          proxy.$modal.msgSuccess("修改成功");
          open.value = false;
          getList();
        });
      } else {
        addProject(form.value).then(response => {
          proxy.$modal.msgSuccess("新增成功");
          open.value = false;
          getList();
        });
      }
    }
  });
}

/** 删除按钮操作 */
function handleDelete(row) {
  const projectIds = row.projectId || ids.value;
  proxy.$modal.confirm('是否确认删除非遗项目编号为"' + projectIds + '"的数据项？').then(function() {
    return delProject(projectIds);
  }).then(() => {
    getList();
    proxy.$modal.msgSuccess("删除成功");
  }).catch(() => {});
}

/** 导出按钮操作 */
function handleExport() {
  proxy.download("ich/project/export", {
    ...queryParams.value
  }, `project_${new Date().getTime()}.xlsx`);
}

/** 提交审核 */
function handleSubmit(row) {
  proxy.$modal.confirm('确认提交项目"' + row.projectName + '"进行审核？').then(function() {
    return submitProject(row.projectId);
  }).then(() => {
    getList();
    proxy.$modal.msgSuccess("提交成功");
  }).catch(() => {});
}

/** 打开审核对话框 */
function handleAudit(row) {
  auditForm.value = {
    projectId: row.projectId,
    projectName: row.projectName,
    currentStatus: row.currentStatus,
    auditResult: '1',
    auditOpinion: ''
  };
  auditOpen.value = true;
}

/** 提交审核 */
function submitAudit() {
  proxy.$refs["auditRef"].validate(valid => {
    if (valid) {
      auditProject(auditForm.value).then(response => {
        proxy.$modal.msgSuccess("审核完成");
        auditOpen.value = false;
        getList();
      });
    }
  });
}

/** 处理查询地区选择变化 */
function handleRegionChange(value) {
  if (value && value.length > 0) {
    queryParams.value.regionCode = value[value.length - 1];
  } else {
    queryParams.value.regionCode = null;
  }
}

/** 处理表单地区选择变化 */
function handleFormRegionChange(value) {
  if (value && value.length > 0) {
    form.value.regionCode = value[value.length - 1];
    // 查找地区名称
    const region = regionOptions.value[0].children.find(item => item.code === form.value.regionCode);
    form.value.regionName = region ? region.name : '';
  } else {
    form.value.regionCode = null;
    form.value.regionName = null;
  }
}

getList();
</script>
