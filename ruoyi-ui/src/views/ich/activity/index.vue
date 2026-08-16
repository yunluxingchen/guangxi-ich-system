<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryRef" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="活动名称" prop="activityName">
        <el-input
          v-model="queryParams.activityName"
          placeholder="请输入活动名称"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="活动类型" prop="activityType">
        <el-select v-model="queryParams.activityType" placeholder="请选择活动类型" clearable>
          <el-option
            v-for="dict in ich_activity_type"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="活动状态" prop="status">
        <el-select v-model="queryParams.status" placeholder="请选择活动状态" clearable>
          <el-option label="正常" value="0" />
          <el-option label="停用" value="1" />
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
          v-hasPermi="['ich:activity:add']"
        >新增</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="success"
          plain
          icon="Edit"
          :disabled="single"
          @click="handleUpdate"
          v-hasPermi="['ich:activity:edit']"
        >修改</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="danger"
          plain
          icon="Delete"
          :disabled="multiple"
          @click="handleDelete"
          v-hasPermi="['ich:activity:remove']"
        >删除</el-button>
      </el-col>
      <right-toolbar v-model:showSearch="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="activityList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="活动编号" align="center" prop="activityNo" width="120" />
      <el-table-column label="活动名称" align="center" prop="activityName" :show-overflow-tooltip="true" />
      <el-table-column label="活动类型" align="center" prop="activityType" width="100">
        <template #default="scope">
          <dict-tag :options="ich_activity_type" :value="scope.row.activityType"/>
        </template>
      </el-table-column>
      <el-table-column label="开始时间" align="center" prop="startTime" width="160">
        <template #default="scope">
          <span>{{ parseTime(scope.row.startTime) }}</span>
        </template>
      </el-table-column>
      <el-table-column label="结束时间" align="center" prop="endTime" width="160">
        <template #default="scope">
          <span>{{ parseTime(scope.row.endTime) }}</span>
        </template>
      </el-table-column>
      <el-table-column label="活动地点" align="center" prop="location" :show-overflow-tooltip="true" />
      <el-table-column label="报名人数" align="center" width="120">
        <template #default="scope">
          <span>{{ scope.row.currentParticipants || 0 }} / {{ scope.row.maxParticipants || '不限' }}</span>
        </template>
      </el-table-column>
      <el-table-column label="状态" align="center" prop="status" width="80">
        <template #default="scope">
          <dict-tag :options="[{label: '正常', value: '0'}, {label: '停用', value: '1'}]" :value="scope.row.status"/>
        </template>
      </el-table-column>
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width" width="250">
        <template #default="scope">
          <el-button link type="primary" icon="Edit" @click="handleUpdate(scope.row)" v-hasPermi="['ich:activity:edit']">修改</el-button>
          <el-button link type="primary" icon="User" @click="handleSignupList(scope.row)" v-hasPermi="['ich:activity:signup:list']">报名名单</el-button>
          <el-button link type="danger" icon="Delete" @click="handleDelete(scope.row)" v-hasPermi="['ich:activity:remove']">删除</el-button>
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

    <!-- 添加或修改活动对话框 -->
    <el-dialog :title="title" v-model="open" width="800px" append-to-body>
      <el-form ref="activityRef" :model="form" :rules="rules" label-width="100px">
        <el-row>
          <el-col :span="12">
            <el-form-item label="活动名称" prop="activityName">
              <el-input v-model="form.activityName" placeholder="请输入活动名称" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="活动类型" prop="activityType">
              <el-select v-model="form.activityType" placeholder="请选择活动类型" style="width: 100%">
                <el-option
                  v-for="dict in ich_activity_type"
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
            <el-form-item label="开始时间" prop="startTime">
              <el-date-picker
                v-model="form.startTime"
                type="datetime"
                placeholder="选择开始时间"
                style="width: 100%"
              />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="结束时间" prop="endTime">
              <el-date-picker
                v-model="form.endTime"
                type="datetime"
                placeholder="选择结束时间"
                style="width: 100%"
              />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="12">
            <el-form-item label="报名开始" prop="registrationStart">
              <el-date-picker
                v-model="form.registrationStart"
                type="datetime"
                placeholder="选择报名开始时间"
                style="width: 100%"
              />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="报名结束" prop="registrationEnd">
              <el-date-picker
                v-model="form.registrationEnd"
                type="datetime"
                placeholder="选择报名结束时间"
                style="width: 100%"
              />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="12">
            <el-form-item label="活动地点" prop="location">
              <el-input v-model="form.location" placeholder="请输入活动地点" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="人数上限" prop="maxParticipants">
              <el-input-number v-model="form.maxParticipants" :min="0" :max="9999" placeholder="0表示不限" style="width: 100%" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="12">
            <el-form-item label="联系人" prop="contactName">
              <el-input v-model="form.contactName" placeholder="请输入联系人" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="联系电话" prop="contactPhone">
              <el-input v-model="form.contactPhone" placeholder="请输入联系电话" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-form-item label="主办单位" prop="organizer">
          <el-input v-model="form.organizer" placeholder="请输入主办单位" />
        </el-form-item>
        <el-form-item label="协办单位" prop="coOrganizer">
          <el-input v-model="form.coOrganizer" placeholder="请输入协办单位" />
        </el-form-item>
        <el-form-item label="活动描述" prop="activityDesc">
          <el-input v-model="form.activityDesc" type="textarea" :rows="4" placeholder="请输入活动描述" />
        </el-form-item>
        <el-form-item label="封面图片">
          <image-upload v-model="form.coverImage" :limit="1" />
        </el-form-item>
      </el-form>
      <template #footer>
        <div class="dialog-footer">
          <el-button type="primary" @click="submitForm">确 定</el-button>
          <el-button @click="cancel">取 消</el-button>
        </div>
      </template>
    </el-dialog>

    <!-- 报名名单对话框 -->
    <el-dialog title="报名名单" v-model="signupOpen" width="800px" append-to-body>
      <el-row :gutter="10" class="mb8">
        <el-col :span="1.5">
          <el-button
            type="warning"
            plain
            icon="Download"
            @click="handleExportSignup"
          >导出Excel</el-button>
        </el-col>
      </el-row>
      <el-table v-loading="signupLoading" :data="signupList">
        <el-table-column label="序号" type="index" width="50" align="center" />
        <el-table-column label="报名人姓名" align="center" prop="signupName" />
        <el-table-column label="联系电话" align="center" prop="signupPhone" />
        <el-table-column label="报名人数" align="center" prop="signupCount" />
        <el-table-column label="报名时间" align="center" prop="createTime" width="160">
          <template #default="scope">
            <span>{{ parseTime(scope.row.createTime) }}</span>
          </template>
        </el-table-column>
        <el-table-column label="状态" align="center" prop="status">
          <template #default="scope">
            <el-tag :type="getSignupStatusType(scope.row.status)">
              {{ getSignupStatusLabel(scope.row.status) }}
            </el-tag>
          </template>
        </el-table-column>
        <el-table-column label="操作" align="center" width="150">
          <template #default="scope">
            <el-button 
              v-if="scope.row.status === '0'" 
              link type="primary" 
              @click="handleConfirmSignup(scope.row)"
            >确认</el-button>
            <el-button 
              v-if="scope.row.status === '0'" 
              link type="danger" 
              @click="handleRejectSignup(scope.row)"
            >拒绝</el-button>
          </template>
        </el-table-column>
      </el-table>
    </el-dialog>
  </div>
</template>

<script setup name="IchActivity">
import { listActivity, getActivity, delActivity, addActivity, updateActivity } from "@/api/ich/activity";
import { listSignup, exportSignup, confirmSignup, rejectSignup } from "@/api/ich/signup";

const { proxy } = getCurrentInstance();
const { ich_activity_type } = proxy.useDict('ich_activity_type');

const activityList = ref([]);
const open = ref(false);
const signupOpen = ref(false);
const loading = ref(true);
const signupLoading = ref(false);
const showSearch = ref(true);
const ids = ref([]);
const single = ref(true);
const multiple = ref(true);
const total = ref(0);
const title = ref("");
const signupList = ref([]);
const currentActivity = ref({});

const data = reactive({
  form: {},
  queryParams: {
    pageNum: 1,
    pageSize: 10,
    activityName: null,
    activityType: null,
    status: null
  },
  rules: {
    activityName: [{ required: true, message: "活动名称不能为空", trigger: "blur" }],
    activityType: [{ required: true, message: "活动类型不能为空", trigger: "change" }],
    startTime: [{ required: true, message: "开始时间不能为空", trigger: "change" }],
    endTime: [{ required: true, message: "结束时间不能为空", trigger: "change" }],
    location: [{ required: true, message: "活动地点不能为空", trigger: "blur" }]
  }
});

const { queryParams, form, rules } = toRefs(data);

/** 查询活动列表 */
function getList() {
  loading.value = true;
  listActivity(queryParams.value).then(response => {
    activityList.value = response.rows;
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
    activityId: null,
    activityName: null,
    activityType: null,
    activityDesc: null,
    startTime: null,
    endTime: null,
    registrationStart: null,
    registrationEnd: null,
    location: null,
    maxParticipants: 0,
    contactName: null,
    contactPhone: null,
    organizer: null,
    coOrganizer: null,
    coverImage: null,
    status: "0"
  };
  proxy.resetForm("activityRef");
}

/** 搜索按钮操作 */
function handleQuery() {
  queryParams.value.pageNum = 1;
  getList();
}

/** 重置按钮操作 */
function resetQuery() {
  proxy.resetForm("queryRef");
  handleQuery();
}

/** 多选框选中数据 */
function handleSelectionChange(selection) {
  ids.value = selection.map(item => item.activityId);
  single.value = selection.length !== 1;
  multiple.value = !selection.length;
}

/** 新增按钮操作 */
function handleAdd() {
  reset();
  open.value = true;
  title.value = "添加活动";
}

/** 修改按钮操作 */
function handleUpdate(row) {
  reset();
  const activityId = row.activityId || ids.value;
  getActivity(activityId).then(response => {
    form.value = response.data;
    open.value = true;
    title.value = "修改活动";
  });
}

/** 提交按钮 */
function submitForm() {
  proxy.$refs["activityRef"].validate(valid => {
    if (valid) {
      if (form.value.activityId != null) {
        updateActivity(form.value).then(response => {
          proxy.$modal.msgSuccess("修改成功");
          open.value = false;
          getList();
        });
      } else {
        addActivity(form.value).then(response => {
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
  const activityIds = row.activityId || ids.value;
  proxy.$modal.confirm('是否确认删除活动编号为"' + activityIds + '"的数据项？').then(function() {
    return delActivity(activityIds);
  }).then(() => {
    getList();
    proxy.$modal.msgSuccess("删除成功");
  }).catch(() => {});
}

/** 查看报名名单 */
function handleSignupList(row) {
  currentActivity.value = row;
  signupOpen.value = true;
  signupLoading.value = true;
  listSignup({ activityId: row.activityId }).then(response => {
    signupList.value = response.rows;
    signupLoading.value = false;
  });
}

/** 导出报名名单 */
function handleExportSignup() {
  proxy.download("ich/signup/export", {
    activityId: currentActivity.value.activityId
  }, `signup_${currentActivity.value.activityNo}_${new Date().getTime()}.xlsx`);
}

/** 确认报名 */
function handleConfirmSignup(row) {
  proxy.$modal.confirm('确认通过该报名？').then(function() {
    return confirmSignup(row.signupId);
  }).then(() => {
    proxy.$modal.msgSuccess("确认成功");
    handleSignupList(currentActivity.value);
  });
}

/** 拒绝报名 */
function handleRejectSignup(row) {
  proxy.$modal.confirm('确认拒绝该报名？').then(function() {
    return rejectSignup(row.signupId);
  }).then(() => {
    proxy.$modal.msgSuccess("已拒绝");
    handleSignupList(currentActivity.value);
  });
}

/** 获取报名状态类型 */
function getSignupStatusType(status) {
  const typeMap = { '0': 'info', '1': 'success', '2': 'warning', '3': 'danger' };
  return typeMap[status] || 'info';
}

/** 获取报名状态标签 */
function getSignupStatusLabel(status) {
  const labelMap = { '0': '待确认', '1': '已确认', '2': '已取消', '3': '已拒绝' };
  return labelMap[status] || '未知';
}

getList();
</script>
