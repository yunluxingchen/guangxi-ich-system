<template>
  <div class="app-container">
    <!-- 搜索区域 -->
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="88px">
      <el-form-item label="活动名称" prop="activityName">
        <el-input
          v-model="queryParams.activityName"
          placeholder="请输入活动名称"
          clearable
          style="width: 200px"
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="活动类型" prop="activityType">
        <el-select v-model="queryParams.activityType" placeholder="全部类型" clearable style="width: 160px">
          <el-option
            v-for="item in activityTypeOptions"
            :key="item.value"
            :label="item.label"
            :value="item.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="所属地区" prop="regionCode">
        <el-input
          v-model="queryParams.regionCode"
          placeholder="请输入地区代码"
          clearable
          style="width: 160px"
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="活动时间">
        <el-date-picker
          v-model="dateRange"
          type="daterange"
          range-separator="-"
          start-placeholder="开始日期"
          end-placeholder="结束日期"
          value-format="yyyy-MM-dd"
          style="width: 240px"
        />
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="el-icon-search" size="mini" @click="handleQuery">搜索</el-button>
        <el-button icon="el-icon-refresh" size="mini" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <!-- 工具栏 -->
    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button
          type="primary"
          plain
          icon="el-icon-plus"
          size="mini"
          @click="handleAdd"
          v-hasPermi="['ich:activity:add']"
        >新增</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="success"
          plain
          icon="el-icon-edit"
          size="mini"
          :disabled="single"
          @click="handleUpdate"
          v-hasPermi="['ich:activity:edit']"
        >修改</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="danger"
          plain
          icon="el-icon-delete"
          size="mini"
          :disabled="multiple"
          @click="handleDelete"
          v-hasPermi="['ich:activity:remove']"
        >删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="el-icon-download"
          size="mini"
          @click="handleExport"
          v-hasPermi="['ich:activity:export']"
        >导出</el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <!-- 数据表格 -->
    <el-table v-loading="loading" :data="activityList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="活动编号" align="center" prop="activityNo" width="120" />
      <el-table-column label="活动名称" align="center" prop="activityName" min-width="160" :show-overflow-tooltip="true" />
      <el-table-column label="活动类型" align="center" prop="activityType" width="110">
        <template slot-scope="scope">
          <el-tag :type="typeTagStyle(scope.row.activityType)">{{ typeFormat(scope.row.activityType) }}</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="活动地点" align="center" prop="location" width="130" :show-overflow-tooltip="true" />
      <el-table-column label="开始时间" align="center" prop="startTime" width="160">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.startTime, '{y}-{m}-{d} {h}:{i}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="结束时间" align="center" prop="endTime" width="160">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.endTime, '{y}-{m}-{d} {h}:{i}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="人数上限" align="center" prop="maxParticipants" width="90">
        <template slot-scope="scope">
          <span>{{ scope.row.maxParticipants || '不限' }}</span>
        </template>
      </el-table-column>
      <el-table-column label="已报名" align="center" prop="currentParticipants" width="80">
        <template slot-scope="scope">
          <el-button type="text" @click="handleViewSignup(scope.row)">{{ scope.row.currentParticipants || 0 }}</el-button>
        </template>
      </el-table-column>
      <el-table-column label="所属地区" align="center" prop="regionName" width="110" :show-overflow-tooltip="true" />
      <el-table-column label="主办单位" align="center" prop="organizer" width="130" :show-overflow-tooltip="true" />
      <el-table-column label="活动状态" align="center" prop="currentStatus" width="100">
        <template slot-scope="scope">
          <el-tag :type="statusTagStyle(scope.row.currentStatus)">{{ statusFormat(scope.row.currentStatus) }}</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width" width="200">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            icon="el-icon-view"
            @click="handleViewSignup(scope.row)"
          >报名</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-edit"
            @click="handleUpdate(scope.row)"
            v-hasPermi="['ich:activity:edit']"
          >编辑</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['ich:activity:remove']"
          >删除</el-button>
        </template>
      </el-table-column>
    </el-table>

    <pagination
      v-show="total > 0"
      :total="total"
      :page.sync="queryParams.pageNum"
      :limit.sync="queryParams.pageSize"
      @pagination="getList"
    />

    <!-- 添加或修改活动对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="800px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="110px">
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
                  v-for="item in activityTypeOptions"
                  :key="item.value"
                  :label="item.label"
                  :value="item.value"
                />
              </el-select>
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="24">
            <el-form-item label="活动描述" prop="activityDesc">
              <el-input v-model="form.activityDesc" type="textarea" :rows="4" placeholder="请输入活动描述" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="24">
            <el-form-item label="封面图片" prop="coverImage">
              <image-upload v-model="form.coverImage" :limit="1" :fileSize="5" :fileType="['jpg', 'jpeg', 'png', 'gif', 'bmp', 'webp']" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="12">
            <el-form-item label="开始时间" prop="startTime">
              <el-date-picker
                v-model="form.startTime"
                type="datetime"
                placeholder="请选择开始时间"
                value-format="yyyy-MM-dd HH:mm:ss"
                style="width: 100%"
              />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="结束时间" prop="endTime">
              <el-date-picker
                v-model="form.endTime"
                type="datetime"
                placeholder="请选择结束时间"
                value-format="yyyy-MM-dd HH:mm:ss"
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
                placeholder="请选择报名开始时间"
                value-format="yyyy-MM-dd HH:mm:ss"
                style="width: 100%"
              />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="报名结束" prop="registrationEnd">
              <el-date-picker
                v-model="form.registrationEnd"
                type="datetime"
                placeholder="请选择报名结束时间"
                value-format="yyyy-MM-dd HH:mm:ss"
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
              <el-input-number v-model="form.maxParticipants" :min="0" controls-position="right" style="width: 100%" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="12">
            <el-form-item label="地区代码" prop="regionCode">
              <el-input v-model="form.regionCode" placeholder="请输入地区代码" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="地区名称" prop="regionName">
              <el-input v-model="form.regionName" placeholder="请输入地区名称" />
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
        <el-row>
          <el-col :span="12">
            <el-form-item label="主办单位" prop="organizer">
              <el-input v-model="form.organizer" placeholder="请输入主办单位" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="协办单位" prop="coOrganizer">
              <el-input v-model="form.coOrganizer" placeholder="请输入协办单位" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="12">
            <el-form-item label="是否公开" prop="isPublic">
              <el-switch
                v-model="form.isPublic"
                :active-value="1"
                :inactive-value="0"
                active-text="公开"
                inactive-text="不公开"
              />
            </el-form-item>
          </el-col>
        </el-row>
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="submitForm">确 定</el-button>
        <el-button @click="cancel">取 消</el-button>
      </div>
    </el-dialog>

    <!-- 查看报名列表抽屉 -->
    <el-drawer
      :title="'报名列表 - ' + signupActivityName"
      :visible.sync="signupDrawerVisible"
      size="50%"
      direction="rtl"
      append-to-body
    >
      <div style="padding: 0 20px 20px">
        <el-table v-loading="signupLoading" :data="signupList" border stripe>
          <el-table-column label="序号" type="index" width="60" align="center" />
          <el-table-column label="报名人" align="center" prop="userName" min-width="100" />
          <el-table-column label="联系电话" align="center" prop="phone" width="130" />
          <el-table-column label="报名时间" align="center" prop="createTime" width="170">
            <template slot-scope="scope">
              <span>{{ parseTime(scope.row.createTime) }}</span>
            </template>
          </el-table-column>
          <el-table-column label="状态" align="center" prop="status" width="100">
            <template slot-scope="scope">
              <el-tag :type="signupStatusTag(scope.row.status)">{{ signupStatusText(scope.row.status) }}</el-tag>
            </template>
          </el-table-column>
          <el-table-column label="备注" align="center" prop="remark" min-width="120" :show-overflow-tooltip="true" />
          <el-table-column label="操作" align="center" width="100">
            <template slot-scope="scope">
              <el-button
                v-if="scope.row.status === 0"
                size="mini"
                type="text"
                icon="el-icon-check"
                @click="handleConfirmSignup(scope.row)"
              >确认</el-button>
            </template>
          </el-table-column>
        </el-table>
      </div>
    </el-drawer>
  </div>
</template>

<script>
import { listActivity, getActivity, addActivity, updateActivity, delActivity, listSignup, confirmSignup } from "@/api/ich/activity";

export default {
  name: "IchActivity",
  data() {
    return {
      loading: true,
      showSearch: true,
      ids: [],
      single: true,
      multiple: true,
      total: 0,
      activityList: [],
      title: "",
      open: false,
      dateRange: [],
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        activityName: undefined,
        activityType: undefined,
        regionCode: undefined
      },
      form: {},
      rules: {
        activityName: [
          { required: true, message: "活动名称不能为空", trigger: "blur" }
        ],
        activityType: [
          { required: true, message: "请选择活动类型", trigger: "change" }
        ],
        startTime: [
          { required: true, message: "请选择开始时间", trigger: "change" }
        ],
        endTime: [
          { required: true, message: "请选择结束时间", trigger: "change" }
        ],
        location: [
          { required: true, message: "活动地点不能为空", trigger: "blur" }
        ],
        organizer: [
          { required: true, message: "主办单位不能为空", trigger: "blur" }
        ]
      },
      activityTypeOptions: [
        { value: "1", label: "展览展示" },
        { value: "2", label: "演出表演" },
        { value: "3", label: "培训教学" },
        { value: "4", label: "比赛竞技" },
        { value: "5", label: "体验互动" },
        { value: "6", label: "节庆活动" },
        { value: "7", label: "学术研讨" }
      ],
      signupDrawerVisible: false,
      signupLoading: false,
      signupList: [],
      signupActivityName: ""
    };
  },
  created() {
    this.getList();
  },
  methods: {
    getList() {
      this.loading = true;
      listActivity(this.addDateRange(this.queryParams, this.dateRange, 'StartTime', 'EndTime')).then(response => {
        this.activityList = response.rows;
        this.total = response.total;
        this.loading = false;
      });
    },
    typeFormat(type) {
      const item = this.activityTypeOptions.find(o => o.value === String(type));
      return item ? item.label : "未知";
    },
    typeTagStyle(type) {
      const map = { "1": "", "2": "success", "3": "warning", "4": "danger", "5": "info", "6": "success", "7": "warning" };
      return map[String(type)] || "info";
    },
    statusFormat(status) {
      const map = { 0: "未开始", 1: "报名中", 2: "进行中", 3: "已结束", 4: "已取消" };
      return map[status] !== undefined ? map[status] : "未知";
    },
    statusTagStyle(status) {
      const map = { 0: "info", 1: "warning", 2: "success", 3: "", 4: "danger" };
      return map[status] !== undefined ? map[status] : "info";
    },
    signupStatusText(status) {
      const map = { 0: "待确认", 1: "已确认", 2: "已取消" };
      return map[status] !== undefined ? map[status] : "未知";
    },
    signupStatusTag(status) {
      const map = { 0: "warning", 1: "success", 2: "danger" };
      return map[status] !== undefined ? map[status] : "info";
    },
    cancel() {
      this.open = false;
      this.reset();
    },
    reset() {
      this.form = {
        activityId: undefined,
        activityName: undefined,
        activityType: undefined,
        activityDesc: undefined,
        coverImage: undefined,
        startTime: undefined,
        endTime: undefined,
        registrationStart: undefined,
        registrationEnd: undefined,
        location: undefined,
        regionCode: undefined,
        regionName: undefined,
        maxParticipants: undefined,
        contactName: undefined,
        contactPhone: undefined,
        organizer: undefined,
        coOrganizer: undefined,
        isPublic: 1
      };
      this.resetForm("form");
    },
    handleQuery() {
      this.queryParams.pageNum = 1;
      this.getList();
    },
    resetQuery() {
      this.dateRange = [];
      this.resetForm("queryForm");
      this.handleQuery();
    },
    handleSelectionChange(selection) {
      this.ids = selection.map(item => item.activityId);
      this.single = selection.length !== 1;
      this.multiple = !selection.length;
    },
    handleAdd() {
      this.reset();
      this.open = true;
      this.title = "新增活动";
    },
    handleUpdate(row) {
      this.reset();
      const activityId = row.activityId || this.ids[0];
      getActivity(activityId).then(response => {
        this.form = response.data;
        this.open = true;
        this.title = "编辑活动";
      });
    },
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          if (this.form.activityId != undefined) {
            updateActivity(this.form).then(() => {
              this.$modal.msgSuccess("修改成功");
              this.open = false;
              this.getList();
            });
          } else {
            addActivity(this.form).then(() => {
              this.$modal.msgSuccess("新增成功");
              this.open = false;
              this.getList();
            });
          }
        }
      });
    },
    handleDelete(row) {
      const activityIds = row.activityId || this.ids;
      this.$modal.confirm('是否确认删除活动编号为"' + activityIds + '"的数据项？').then(function() {
        return delActivity(activityIds);
      }).then(() => {
        this.getList();
        this.$modal.msgSuccess("删除成功");
      }).catch(() => {});
    },
    handleExport() {
      this.download('ich/activity/export', {
        ...this.queryParams
      }, `activity_${new Date().getTime()}.xlsx`);
    },
    handleViewSignup(row) {
      this.signupActivityName = row.activityName;
      this.signupDrawerVisible = true;
      this.signupLoading = true;
      listSignup(row.activityId).then(response => {
        this.signupList = response.data || response.rows || [];
        this.signupLoading = false;
      }).catch(() => {
        this.signupLoading = false;
      });
    },
    handleConfirmSignup(row) {
      this.$modal.confirm('是否确认该报名记录？').then(() => {
        return confirmSignup(row.signupId);
      }).then(() => {
        this.$modal.msgSuccess("确认成功");
        row.status = 1;
      }).catch(() => {});
    }
  }
};
</script>

<style scoped>
</style>
