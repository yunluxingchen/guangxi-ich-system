<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="88px">
      <el-form-item label="项目名称" prop="projectName">
        <el-input
          v-model="queryParams.projectName"
          placeholder="请输入项目名称"
          clearable
          style="width: 200px"
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="非遗类别" prop="projectCategory">
        <el-select v-model="queryParams.projectCategory" placeholder="请选择非遗类别" clearable style="width: 200px">
          <el-option
            v-for="dict in dict.type.ich_category"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="保护级别" prop="protectionLevel">
        <el-select v-model="queryParams.protectionLevel" placeholder="请选择保护级别" clearable style="width: 200px">
          <el-option
            v-for="dict in dict.type.ich_protection_level"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="当前状态" prop="currentStatus">
        <el-select v-model="queryParams.currentStatus" placeholder="请选择当前状态" clearable style="width: 200px">
          <el-option
            v-for="dict in dict.type.ich_audit_status"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="地区代码" prop="regionCode">
        <el-input
          v-model="queryParams.regionCode"
          placeholder="请输入地区代码"
          clearable
          style="width: 200px"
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
          v-hasPermi="['ich:project:add']"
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
          v-hasPermi="['ich:project:edit']"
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
          v-hasPermi="['ich:project:remove']"
        >删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="el-icon-download"
          size="mini"
          @click="handleExport"
          v-hasPermi="['ich:project:export']"
        >导出</el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="projectList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="项目编号" align="center" prop="projectNo" width="120" />
      <el-table-column label="项目名称" align="center" prop="projectName" :show-overflow-tooltip="true" min-width="180" />
      <el-table-column label="非遗类别" align="center" prop="projectCategory" width="160">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.ich_category" :value="scope.row.projectCategory" />
        </template>
      </el-table-column>
      <el-table-column label="保护级别" align="center" prop="protectionLevel" width="100">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.ich_protection_level" :value="scope.row.protectionLevel" />
        </template>
      </el-table-column>
      <el-table-column label="所属地区" align="center" prop="regionName" :show-overflow-tooltip="true" width="120" />
      <el-table-column label="所属民族" align="center" prop="ethnicGroup" width="90" />
      <el-table-column label="当前状态" align="center" prop="currentStatus" width="100">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.ich_audit_status" :value="scope.row.currentStatus" />
        </template>
      </el-table-column>
      <el-table-column label="浏览次数" align="center" prop="viewCount" width="90" />
      <el-table-column label="创建时间" align="center" prop="createTime" width="160">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.createTime) }}</span>
        </template>
      </el-table-column>
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width" width="240">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            icon="el-icon-view"
            @click="handleDetail(scope.row)"
            v-hasPermi="['ich:project:query']"
          >详情</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-edit"
            @click="handleUpdate(scope.row)"
            v-hasPermi="['ich:project:edit']"
          >编辑</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['ich:project:remove']"
          >删除</el-button>
          <el-button
            v-if="scope.row.currentStatus == '0' || scope.row.currentStatus == '-1'"
            size="mini"
            type="text"
            icon="el-icon-s-promotion"
            @click="handleSubmit(scope.row)"
            v-hasPermi="['ich:project:edit']"
          >提交</el-button>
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

    <!-- 添加或修改非遗项目对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="850px" append-to-body :close-on-click-modal="false">
      <el-form ref="form" :model="form" :rules="rules" label-width="110px">
        <el-tabs v-model="formTab">
          <el-tab-pane label="基本信息" name="basic">
            <el-row>
              <el-col :span="12">
                <el-form-item label="项目名称" prop="projectName">
                  <el-input v-model="form.projectName" placeholder="请输入项目名称" />
                </el-form-item>
              </el-col>
              <el-col :span="12">
                <el-form-item label="项目编号" prop="projectNo">
                  <el-input v-model="form.projectNo" placeholder="自动生成" disabled />
                </el-form-item>
              </el-col>
              <el-col :span="12">
                <el-form-item label="非遗类别" prop="projectCategory">
                  <el-select v-model="form.projectCategory" placeholder="请选择非遗类别" style="width: 100%">
                    <el-option v-for="dict in dict.type.ich_category" :key="dict.value" :label="dict.label" :value="dict.value" />
                  </el-select>
                </el-form-item>
              </el-col>
              <el-col :span="12">
                <el-form-item label="保护级别" prop="protectionLevel">
                  <el-select v-model="form.protectionLevel" placeholder="请选择保护级别" style="width: 100%">
                    <el-option v-for="dict in dict.type.ich_protection_level" :key="dict.value" :label="dict.label" :value="dict.value" />
                  </el-select>
                </el-form-item>
              </el-col>
              <el-col :span="12">
                <el-form-item label="所属民族" prop="ethnicGroup">
                  <el-select v-model="form.ethnicGroup" placeholder="请选择所属民族" style="width: 100%" filterable allow-create>
                    <el-option v-for="item in ethnicOptions" :key="item" :label="item" :value="item" />
                  </el-select>
                </el-form-item>
              </el-col>
              <el-col :span="12">
                <el-form-item label="批次号" prop="batchNo">
                  <el-input v-model="form.batchNo" placeholder="请输入批次号" />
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
            </el-row>
          </el-tab-pane>

          <el-tab-pane label="详细介绍" name="detail">
            <el-form-item label="项目简介" prop="projectIntro">
              <el-input v-model="form.projectIntro" type="textarea" :rows="3" placeholder="请输入项目简介" />
            </el-form-item>
            <el-form-item label="历史渊源" prop="historicalOrigin">
              <el-input v-model="form.historicalOrigin" type="textarea" :rows="3" placeholder="请输入历史渊源" />
            </el-form-item>
            <el-form-item label="项目内容" prop="projectContent">
              <el-input v-model="form.projectContent" type="textarea" :rows="4" placeholder="请输入项目基本内容" />
            </el-form-item>
            <el-form-item label="传承状况" prop="inheritanceStatus">
              <el-input v-model="form.inheritanceStatus" type="textarea" :rows="3" placeholder="请输入传承状况" />
            </el-form-item>
            <el-form-item label="保护措施" prop="protectionMeasures">
              <el-input v-model="form.protectionMeasures" type="textarea" :rows="3" placeholder="请输入保护措施" />
            </el-form-item>
            <el-form-item label="备注" prop="remark">
              <el-input v-model="form.remark" type="textarea" :rows="2" placeholder="请输入备注" />
            </el-form-item>
          </el-tab-pane>

          <el-tab-pane label="媒体资源" name="media">
            <el-form-item label="封面图片">
              <image-upload v-model="form.coverImage" :limit="1" :fileSize="5" :fileType="['jpg', 'jpeg', 'png', 'gif', 'bmp', 'webp']" />
            </el-form-item>
            <el-divider content-position="left">图片图库</el-divider>
            <el-form-item label="项目图片">
              <image-upload v-model="galleryImages" :limit="10" :fileSize="5" :fileType="['jpg', 'jpeg', 'png', 'gif', 'bmp', 'webp']" />
              <div class="el-upload__tip">支持JPG、PNG等格式，最多上传10张，每张不超过5MB</div>
            </el-form-item>
            <el-divider content-position="left">视频资源</el-divider>
            <el-form-item label="视频链接">
              <div v-for="(vid, idx) in videoUrls" :key="idx" style="display:flex;gap:8px;margin-bottom:8px;">
                <el-input v-model="videoUrls[idx]" placeholder="请输入视频URL（支持Bilibili等）" style="flex:1" />
                <el-button type="danger" icon="el-icon-delete" circle size="mini" @click="videoUrls.splice(idx, 1)" />
              </div>
              <el-button type="primary" icon="el-icon-plus" size="mini" plain @click="videoUrls.push('')">添加视频链接</el-button>
            </el-form-item>
          </el-tab-pane>
        </el-tabs>
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="submitForm">确 定</el-button>
        <el-button @click="cancel">取 消</el-button>
      </div>
    </el-dialog>

    <!-- 项目详情抽屉 -->
    <el-drawer
      title="非遗项目详情"
      :visible.sync="detailVisible"
      size="50%"
      append-to-body
      :before-close="handleDetailClose"
    >
      <div class="detail-container" v-if="detailData.projectId">
        <el-descriptions :column="2" border size="medium">
          <el-descriptions-item label="项目编号">{{ detailData.projectNo }}</el-descriptions-item>
          <el-descriptions-item label="项目名称">{{ detailData.projectName }}</el-descriptions-item>
          <el-descriptions-item label="非遗类别">
            <dict-tag :options="dict.type.ich_category" :value="detailData.projectCategory" />
          </el-descriptions-item>
          <el-descriptions-item label="保护级别">
            <dict-tag :options="dict.type.ich_protection_level" :value="detailData.protectionLevel" />
          </el-descriptions-item>
          <el-descriptions-item label="所属地区">{{ detailData.regionName }}</el-descriptions-item>
          <el-descriptions-item label="地区代码">{{ detailData.regionCode }}</el-descriptions-item>
          <el-descriptions-item label="所属民族">{{ detailData.ethnicGroup }}</el-descriptions-item>
          <el-descriptions-item label="批次号">{{ detailData.batchNo || '—' }}</el-descriptions-item>
          <el-descriptions-item label="当前状态">
            <dict-tag :options="dict.type.ich_audit_status" :value="detailData.currentStatus" />
          </el-descriptions-item>
          <el-descriptions-item label="浏览次数">{{ detailData.viewCount }}</el-descriptions-item>
          <el-descriptions-item label="创建时间">{{ parseTime(detailData.createTime) }}</el-descriptions-item>
          <el-descriptions-item label="更新时间">{{ parseTime(detailData.updateTime) }}</el-descriptions-item>
        </el-descriptions>
        <el-divider content-position="left">封面图片</el-divider>
        <div v-if="detailData.coverImage" class="detail-cover">
          <el-image :src="getImageSrc(detailData.coverImage)" fit="contain" style="max-width: 100%; max-height: 300px" :preview-src-list="[getImageSrc(detailData.coverImage)]" />
        </div>
        <div v-else class="detail-empty">暂无封面图片</div>
        <div v-if="detailData.mediaList && detailData.mediaList.length > 0">
          <el-divider content-position="left">多媒体资源 ({{ detailData.mediaList.length }})</el-divider>
          <div class="detail-media-grid">
            <div v-for="m in detailData.mediaList" :key="m.resourceId" class="detail-media-item">
              <el-image v-if="m.resourceType === 'IMAGE'" :src="getImageSrc(m.fileUrl)" fit="cover" style="width:120px;height:90px;border-radius:4px" :preview-src-list="[getImageSrc(m.fileUrl)]" />
              <span v-else-if="m.resourceType === 'VIDEO'" class="detail-video-tag"><i class="el-icon-video-camera"></i> 视频</span>
              <div class="detail-media-name">{{ m.description || m.originalName || m.resourceName }}</div>
            </div>
          </div>
        </div>
        <el-divider content-position="left">项目简介</el-divider>
        <div class="detail-text">{{ detailData.projectIntro || '暂无' }}</div>
        <el-divider content-position="left">历史渊源</el-divider>
        <div class="detail-text">{{ detailData.historicalOrigin || '暂无' }}</div>
        <el-divider content-position="left">项目内容</el-divider>
        <div class="detail-text">{{ detailData.projectContent || '暂无' }}</div>
        <el-divider content-position="left">传承状况</el-divider>
        <div class="detail-text">{{ detailData.inheritanceStatus || '暂无' }}</div>
        <el-divider content-position="left">保护措施</el-divider>
        <div class="detail-text">{{ detailData.protectionMeasures || '暂无' }}</div>
        <el-divider v-if="detailData.remark" content-position="left">备注</el-divider>
        <div v-if="detailData.remark" class="detail-text">{{ detailData.remark }}</div>
      </div>
    </el-drawer>
  </div>
</template>

<script>
import { listProject, getProject, addProject, updateProject, delProject, submitProject } from "@/api/ich/project";
import request from '@/utils/request'

export default {
  name: "IchProject",
  dicts: ['ich_category', 'ich_protection_level', 'ich_audit_status'],
  data() {
    return {
      loading: true,
      ids: [],
      single: true,
      multiple: true,
      showSearch: true,
      total: 0,
      projectList: [],
      title: "",
      open: false,
      formTab: "basic",
      detailVisible: false,
      detailData: {},
      galleryImages: '',
      videoUrls: [],
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        projectName: undefined,
        projectCategory: undefined,
        protectionLevel: undefined,
        currentStatus: undefined,
        regionCode: undefined
      },
      form: {},
      rules: {
        projectName: [
          { required: true, message: "项目名称不能为空", trigger: "blur" }
        ],
        projectCategory: [
          { required: true, message: "非遗类别不能为空", trigger: "change" }
        ],
        protectionLevel: [
          { required: true, message: "保护级别不能为空", trigger: "change" }
        ],
        regionCode: [
          { required: true, message: "地区代码不能为空", trigger: "blur" }
        ],
        regionName: [
          { required: true, message: "地区名称不能为空", trigger: "blur" }
        ]
      },
      ethnicOptions: [
        "壮族", "汉族", "瑶族", "苗族", "侗族",
        "仫佬族", "毛南族", "京族", "水族", "彝族",
        "回族", "满族", "土家族", "布依族", "其他"
      ]
    };
  },
  created() {
    this.getList();
  },
  methods: {
    /** 查询非遗项目列表 */
    getList() {
      this.loading = true;
      listProject(this.queryParams).then(response => {
        this.projectList = response.rows;
        this.total = response.total;
        this.loading = false;
      });
    },
    /** 取消按钮 */
    cancel() {
      this.open = false;
      this.reset();
    },
    /** 表单重置 */
    reset() {
      this.form = {
        projectId: undefined,
        projectNo: undefined,
        projectName: undefined,
        projectCategory: undefined,
        protectionLevel: undefined,
        ethnicGroup: undefined,
        regionCode: undefined,
        regionName: undefined,
        batchNo: undefined,
        projectIntro: undefined,
        historicalOrigin: undefined,
        projectContent: undefined,
        inheritanceStatus: undefined,
        protectionMeasures: undefined,
        coverImage: undefined,
        remark: undefined
      };
      this.galleryImages = '';
      this.videoUrls = [];
      this.formTab = 'basic';
      this.resetForm("form");
    },
    /** 搜索按钮操作 */
    handleQuery() {
      this.queryParams.pageNum = 1;
      this.getList();
    },
    /** 重置按钮操作 */
    resetQuery() {
      this.resetForm("queryForm");
      this.handleQuery();
    },
    /** 多选框选中数据 */
    handleSelectionChange(selection) {
      this.ids = selection.map(item => item.projectId);
      this.single = selection.length !== 1;
      this.multiple = !selection.length;
    },
    /** 新增按钮操作 */
    handleAdd() {
      this.reset();
      this.open = true;
      this.title = "新增非遗项目";
    },
    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset();
      const projectId = row.projectId || this.ids;
      getProject(projectId).then(response => {
        this.form = response.data;
        // 从 mediaList 中提取图库图片和视频
        const mediaList = response.data.mediaList || [];
        const imgUrls = mediaList.filter(m => m.resourceType === 'IMAGE' && !m.isCover).map(m => m.fileUrl);
        this.galleryImages = imgUrls.join(',');
        this.videoUrls = mediaList.filter(m => m.resourceType === 'VIDEO').map(m => m.fileUrl);
        if (this.videoUrls.length === 0) this.videoUrls = [];
        this.open = true;
        this.title = "修改非遗项目";
      });
    },
    /** 构建媒体资源列表 */
    buildMediaList() {
      const mediaList = [];
      let sortOrder = 1;
      // 图库图片
      if (this.galleryImages) {
        const imgs = this.galleryImages.split(',').filter(u => u.trim());
        for (const url of imgs) {
          const name = url.split('/').pop();
          mediaList.push({
            resourceType: 'IMAGE', resourceName: name, originalName: name,
            fileSuffix: name.split('.').pop() || 'jpg',
            filePath: url, fileUrl: url, isCover: 0,
            sortOrder: sortOrder++, status: '0', delFlag: '0'
          });
        }
      }
      // 视频链接
      for (const url of this.videoUrls) {
        if (url && url.trim()) {
          mediaList.push({
            resourceType: 'VIDEO', resourceName: '视频资源',
            originalName: '视频资源', fileSuffix: 'mp4',
            filePath: url.trim(), fileUrl: url.trim(), isCover: 0,
            sortOrder: sortOrder++, status: '0', delFlag: '0'
          });
        }
      }
      return mediaList;
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          const submitData = { ...this.form };
          submitData.mediaList = this.buildMediaList();
          if (submitData.projectId != undefined) {
            updateProject(submitData).then(response => {
              this.$modal.msgSuccess("修改成功");
              this.open = false;
              this.getList();
            });
          } else {
            addProject(submitData).then(response => {
              this.$modal.msgSuccess("新增成功");
              this.open = false;
              this.getList();
            });
          }
        }
      });
    },
    /** 删除按钮操作 */
    handleDelete(row) {
      const projectIds = row.projectId || this.ids;
      this.$modal.confirm('是否确认删除项目编号为"' + projectIds + '"的数据项？').then(function() {
        return delProject(projectIds);
      }).then(() => {
        this.getList();
        this.$modal.msgSuccess("删除成功");
      }).catch(() => {});
    },
    /** 提交审核操作 */
    handleSubmit(row) {
      const projectId = row.projectId;
      this.$modal.confirm('是否确认提交项目"' + row.projectName + '"进行审核？').then(function() {
        return submitProject(projectId);
      }).then(() => {
        this.getList();
        this.$modal.msgSuccess("提交审核成功");
      }).catch(() => {});
    },
    /** 查看详情 */
    handleDetail(row) {
      const projectId = row.projectId;
      getProject(projectId).then(response => {
        this.detailData = response.data;
        this.detailVisible = true;
      });
    },
    /** 关闭详情抽屉 */
    handleDetailClose(done) {
      this.detailData = {};
      done();
    },
    /** 导出按钮操作 */
    handleExport() {
      this.download('ich/project/export', {
        ...this.queryParams
      }, `project_${new Date().getTime()}.xlsx`);
    },
    getImageSrc(url) {
      if (!url) return '';
      if (url.startsWith('http://') || url.startsWith('https://')) return url;
      return process.env.VUE_APP_BASE_API + url;
    }
  }
};
</script>

<style lang="scss" scoped>
.detail-container {
  padding: 0 20px 20px;
}
.detail-text {
  padding: 8px 0;
  line-height: 1.8;
  color: #606266;
  white-space: pre-wrap;
  word-break: break-all;
}
.detail-cover {
  padding: 8px 0;
  text-align: center;
}
.detail-empty {
  padding: 8px 0;
  color: #909399;
  font-style: italic;
}
.detail-media-grid {
  display: flex;
  flex-wrap: wrap;
  gap: 12px;
  padding: 8px 0;
}
.detail-media-item {
  text-align: center;
}
.detail-media-name {
  font-size: 12px;
  color: #909399;
  margin-top: 4px;
  max-width: 120px;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}
.detail-video-tag {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  width: 120px;
  height: 90px;
  background: #f0f2f5;
  border-radius: 4px;
  color: #409eff;
  font-size: 14px;
}
</style>
