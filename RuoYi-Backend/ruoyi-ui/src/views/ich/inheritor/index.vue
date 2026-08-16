<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="88px">
      <el-form-item label="传承人姓名" prop="inheritorName">
        <el-input
          v-model="queryParams.inheritorName"
          placeholder="请输入传承人姓名"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="传承人级别" prop="inheritorLevel">
        <el-select v-model="queryParams.inheritorLevel" placeholder="请选择级别" clearable>
          <el-option
            v-for="item in levelOptions"
            :key="item.value"
            :label="item.label"
            :value="item.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="民族" prop="ethnicGroup">
        <el-select v-model="queryParams.ethnicGroup" placeholder="请选择民族" clearable>
          <el-option
            v-for="item in ethnicOptions"
            :key="item"
            :label="item"
            :value="item"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="当前状态" prop="currentStatus">
        <el-select v-model="queryParams.currentStatus" placeholder="请选择状态" clearable>
          <el-option
            v-for="item in statusOptions"
            :key="item.value"
            :label="item.label"
            :value="item.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="地区代码" prop="regionCode">
        <el-input
          v-model="queryParams.regionCode"
          placeholder="请输入地区代码"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="el-icon-search" size="mini" @click="handleQuery">搜索</el-button>
        <el-button icon="el-icon-refresh" size="mini" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button
          type="primary"
          plain
          icon="el-icon-plus"
          size="mini"
          @click="handleAdd"
          v-hasPermi="['ich:inheritor:add']"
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
          v-hasPermi="['ich:inheritor:edit']"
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
          v-hasPermi="['ich:inheritor:remove']"
        >删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="el-icon-download"
          size="mini"
          @click="handleExport"
          v-hasPermi="['ich:inheritor:export']"
        >导出</el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="inheritorList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="传承人编号" align="center" prop="inheritorNo" width="120" />
      <el-table-column label="姓名" align="center" prop="inheritorName" :show-overflow-tooltip="true" />
      <el-table-column label="性别" align="center" prop="gender" width="70">
        <template slot-scope="scope">
          <span>{{ scope.row.gender === '0' || scope.row.gender === 0 ? '男' : '女' }}</span>
        </template>
      </el-table-column>
      <el-table-column label="民族" align="center" prop="ethnicGroup" width="80" />
      <el-table-column label="关联项目" align="center" prop="projectName" :show-overflow-tooltip="true" />
      <el-table-column label="传承人级别" align="center" prop="inheritorLevel" width="110">
        <template slot-scope="scope">
          <el-tag :type="levelTagType(scope.row.inheritorLevel)">
            {{ levelFormat(scope.row.inheritorLevel) }}
          </el-tag>
        </template>
      </el-table-column>
      <el-table-column label="所属地区" align="center" prop="regionName" :show-overflow-tooltip="true" width="120" />
      <el-table-column label="当前状态" align="center" prop="currentStatus" width="100">
        <template slot-scope="scope">
          <el-tag :type="statusTagType(scope.row.currentStatus)">
            {{ statusFormat(scope.row.currentStatus) }}
          </el-tag>
        </template>
      </el-table-column>
      <el-table-column label="联系电话" align="center" prop="phone" width="120" />
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width" width="200">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            icon="el-icon-edit"
            @click="handleUpdate(scope.row)"
            v-hasPermi="['ich:inheritor:edit']"
          >编辑</el-button>
          <el-button
            v-if="scope.row.currentStatus === 0 || scope.row.currentStatus === -1"
            size="mini"
            type="text"
            icon="el-icon-s-promotion"
            @click="handleSubmit(scope.row)"
            v-hasPermi="['ich:inheritor:edit']"
          >提交审核</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['ich:inheritor:remove']"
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

    <!-- 添加或修改传承人对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="780px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="100px">
        <el-row>
          <el-col :span="12">
            <el-form-item label="姓名" prop="inheritorName">
              <el-input v-model="form.inheritorName" placeholder="请输入姓名" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="性别" prop="gender">
              <el-radio-group v-model="form.gender">
                <el-radio label="0">男</el-radio>
                <el-radio label="1">女</el-radio>
              </el-radio-group>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="出生日期" prop="birthDate">
              <el-date-picker
                v-model="form.birthDate"
                type="date"
                value-format="yyyy-MM-dd"
                placeholder="请选择出生日期"
                style="width: 100%"
              />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="身份证号" prop="idCard">
              <el-input v-model="form.idCard" placeholder="请输入身份证号" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="民族" prop="ethnicGroup">
              <el-select v-model="form.ethnicGroup" placeholder="请选择民族" style="width: 100%">
                <el-option
                  v-for="item in ethnicOptions"
                  :key="item"
                  :label="item"
                  :value="item"
                />
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="学历" prop="education">
              <el-select v-model="form.education" placeholder="请选择学历" style="width: 100%">
                <el-option
                  v-for="item in educationOptions"
                  :key="item"
                  :label="item"
                  :value="item"
                />
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="关联项目" prop="projectId">
              <el-select
                v-model="form.projectId"
                placeholder="请选择关联项目"
                filterable
                style="width: 100%"
                @change="handleProjectChange"
              >
                <el-option
                  v-for="item in projectOptions"
                  :key="item.projectId"
                  :label="item.projectName"
                  :value="item.projectId"
                />
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="传承人级别" prop="inheritorLevel">
              <el-select v-model="form.inheritorLevel" placeholder="请选择传承人级别" style="width: 100%">
                <el-option
                  v-for="item in levelOptions"
                  :key="item.value"
                  :label="item.label"
                  :value="item.value"
                />
              </el-select>
            </el-form-item>
          </el-col>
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
          <el-col :span="12">
            <el-form-item label="详细地址" prop="address">
              <el-input v-model="form.address" placeholder="请输入详细地址" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="联系电话" prop="phone">
              <el-input v-model="form.phone" placeholder="请输入联系电话" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="电子邮箱" prop="email">
              <el-input v-model="form.email" placeholder="请输入电子邮箱" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="工作单位" prop="workUnit">
              <el-input v-model="form.workUnit" placeholder="请输入工作单位" />
            </el-form-item>
          </el-col>
          <el-col :span="24">
            <el-form-item label="传承故事" prop="inheritanceStory">
              <el-input v-model="form.inheritanceStory" type="textarea" :rows="3" placeholder="请输入传承故事" />
            </el-form-item>
          </el-col>
          <el-col :span="24">
            <el-form-item label="技艺特长" prop="artSkills">
              <el-input v-model="form.artSkills" type="textarea" :rows="3" placeholder="请输入技艺特长" />
            </el-form-item>
          </el-col>
          <el-col :span="24">
            <el-form-item label="获得荣誉" prop="honors">
              <el-input v-model="form.honors" type="textarea" :rows="3" placeholder="请输入获得荣誉" />
            </el-form-item>
          </el-col>
          <el-col :span="24">
            <el-form-item label="照片" prop="photoUrl">
              <el-input v-model="form.photoUrl" placeholder="请输入照片URL" />
            </el-form-item>
          </el-col>
        </el-row>
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="submitForm">确 定</el-button>
        <el-button @click="cancel">取 消</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
import { listInheritor, getInheritor, addInheritor, updateInheritor, delInheritor, submitInheritor } from "@/api/ich/inheritor";
import { listProject } from "@/api/ich/project";

export default {
  name: "IchInheritor",
  data() {
    return {
      loading: true,
      showSearch: true,
      ids: [],
      single: true,
      multiple: true,
      total: 0,
      inheritorList: [],
      projectOptions: [],
      title: "",
      open: false,
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        inheritorName: undefined,
        inheritorLevel: undefined,
        ethnicGroup: undefined,
        currentStatus: undefined,
        regionCode: undefined
      },
      form: {},
      rules: {
        inheritorName: [
          { required: true, message: "姓名不能为空", trigger: "blur" }
        ],
        gender: [
          { required: true, message: "性别不能为空", trigger: "change" }
        ],
        ethnicGroup: [
          { required: true, message: "民族不能为空", trigger: "change" }
        ],
        projectId: [
          { required: true, message: "关联项目不能为空", trigger: "change" }
        ],
        inheritorLevel: [
          { required: true, message: "传承人级别不能为空", trigger: "change" }
        ]
      },
      levelOptions: [
        { value: 1, label: "国家级" },
        { value: 2, label: "自治区级" },
        { value: 3, label: "市级" },
        { value: 4, label: "县级" }
      ],
      statusOptions: [
        { value: 0, label: "草稿" },
        { value: 1, label: "乡镇初审" },
        { value: 2, label: "县级复审" },
        { value: 3, label: "市级终审" },
        { value: 4, label: "已发布" },
        { value: 5, label: "已归档" },
        { value: -1, label: "已驳回" }
      ],
      ethnicOptions: [
        "壮族", "汉族", "瑶族", "苗族", "侗族",
        "仫佬族", "毛南族", "京族", "水族", "彝族", "其他"
      ],
      educationOptions: [
        "小学", "初中", "高中", "大专", "本科", "硕士", "博士"
      ]
    };
  },
  created() {
    this.getList();
    this.getProjectOptions();
  },
  methods: {
    getList() {
      this.loading = true;
      listInheritor(this.queryParams).then(response => {
        this.inheritorList = response.rows;
        this.total = response.total;
        this.loading = false;
      });
    },
    getProjectOptions() {
      listProject({ pageNum: 1, pageSize: 1000 }).then(response => {
        this.projectOptions = response.rows || [];
      });
    },
    levelFormat(level) {
      const item = this.levelOptions.find(o => o.value === level);
      return item ? item.label : level;
    },
    levelTagType(level) {
      const map = { 1: "danger", 2: "warning", 3: "", 4: "info" };
      return map[level] || "info";
    },
    statusFormat(status) {
      const item = this.statusOptions.find(o => o.value === status);
      return item ? item.label : status;
    },
    statusTagType(status) {
      const map = { 0: "info", 1: "warning", 2: "warning", 3: "warning", 4: "success", 5: "", "-1": "danger" };
      return map[status] !== undefined ? map[status] : "info";
    },
    handleProjectChange(val) {
      const project = this.projectOptions.find(p => p.projectId === val);
      if (project) {
        this.form.projectName = project.projectName;
      }
    },
    cancel() {
      this.open = false;
      this.reset();
    },
    reset() {
      this.form = {
        inheritorId: undefined,
        inheritorName: undefined,
        gender: "0",
        birthDate: undefined,
        idCard: undefined,
        ethnicGroup: undefined,
        education: undefined,
        projectId: undefined,
        projectName: undefined,
        inheritorLevel: undefined,
        regionCode: undefined,
        regionName: undefined,
        address: undefined,
        phone: undefined,
        email: undefined,
        workUnit: undefined,
        inheritanceStory: undefined,
        artSkills: undefined,
        honors: undefined,
        photoUrl: undefined
      };
      this.resetForm("form");
    },
    handleQuery() {
      this.queryParams.pageNum = 1;
      this.getList();
    },
    resetQuery() {
      this.resetForm("queryForm");
      this.handleQuery();
    },
    handleSelectionChange(selection) {
      this.ids = selection.map(item => item.inheritorId);
      this.single = selection.length !== 1;
      this.multiple = !selection.length;
    },
    handleAdd() {
      this.reset();
      this.open = true;
      this.title = "新增传承人";
    },
    handleUpdate(row) {
      this.reset();
      const inheritorId = row.inheritorId || this.ids[0];
      getInheritor(inheritorId).then(response => {
        this.form = response.data;
        this.open = true;
        this.title = "编辑传承人";
      });
    },
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          if (this.form.inheritorId != undefined) {
            updateInheritor(this.form).then(response => {
              this.$modal.msgSuccess("修改成功");
              this.open = false;
              this.getList();
            });
          } else {
            addInheritor(this.form).then(response => {
              this.$modal.msgSuccess("新增成功");
              this.open = false;
              this.getList();
            });
          }
        }
      });
    },
    handleDelete(row) {
      const inheritorIds = row.inheritorId || this.ids;
      this.$modal.confirm('是否确认删除传承人编号为"' + inheritorIds + '"的数据项？').then(function() {
        return delInheritor(inheritorIds);
      }).then(() => {
        this.getList();
        this.$modal.msgSuccess("删除成功");
      }).catch(() => {});
    },
    handleSubmit(row) {
      const inheritorId = row.inheritorId;
      this.$modal.confirm('是否确认提交传承人"' + row.inheritorName + '"进行审核？').then(function() {
        return submitInheritor(inheritorId);
      }).then(() => {
        this.getList();
        this.$modal.msgSuccess("提交审核成功");
      }).catch(() => {});
    },
    handleExport() {
      this.download('ich/inheritor/export', {
        ...this.queryParams
      }, `inheritor_${new Date().getTime()}.xlsx`);
    }
  }
};
</script>

<style scoped>
</style>
