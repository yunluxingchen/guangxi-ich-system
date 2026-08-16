<template>
  <div class="app-container">
    <el-dialog :title="title" :visible.sync="open" width="800px" append-to-body>
      <div class="dialog-content">
        <!-- 左侧角色列表 -->
        <div class="role-list-container">
          <h3>角色列表</h3>
          <div class="role-actions">
            <el-button type="primary" size="small" @click="handleAddRole">
              <i class="el-icon-plus"></i> 新增角色
            </el-button>
            <el-button type="primary" size="small" @click="handleEditRole" :disabled="!selectedRole">
              <i class="el-icon-edit"></i> 编辑角色
            </el-button>
          </div>
          <el-tree
            :data="roleTree"
            node-key="id"
            :props="roleTreeProps"
            @node-click="handleRoleClick"
            default-expand-all
          >
            <template slot-scope="{ node, data }">
              <div class="role-item" :class="{ active: selectedRoleId === data.id }">
                <span>{{ data.label }}</span>
                <el-tag size="small" v-if="data.regionCount" effect="plain">
                  已配置 {{ data.regionCount }} 个地域
                </el-tag>
              </div>
            </template>
          </el-tree>
        </div>
        
        <!-- 右侧地域权限配置 -->
        <div class="region-auth-container">
          <h3>地域权限配置</h3>
          <div v-if="!selectedRole" class="empty-state">
            <el-empty description="请先选择角色" />
          </div>
          <div v-else>
            <el-form :model="form" label-width="80px">
              <el-form-item label="角色名称">
                <el-input v-model="form.roleName" :disabled="true" />
              </el-form-item>
              <el-form-item label="权限字符">
                <el-input v-model="form.roleKey" :disabled="true" />
              </el-form-item>
              <el-form-item label="地域权限">
                <div class="region-search">
                  <el-input
                    v-model="regionSearch"
                    placeholder="搜索地域..."
                    prefix-icon="el-icon-search"
                    style="width: 200px; margin-bottom: 15px"
                  />
                  <el-button type="primary" size="small" @click="selectAllRegion">全选本级</el-button>
                  <el-button type="danger" size="small" @click="clearRegion">清空本级</el-button>
                </div>
                <el-tree
                  :data="regionTree"
                  node-key="id"
                  show-checkbox
                  :check-strictly="false"
                  :default-expand-all="true"
                  :props="regionTreeProps"
                  ref="regionTree"
                  :filter-node-method="filterRegionNode"
                />
              </el-form-item>
            </el-form>
          </div>
        </div>
      </div>
      <div slot="footer" class="dialog-footer">
        <el-button @click="cancel">取消</el-button>
        <el-button type="primary" @click="submitForm" :disabled="!selectedRole">保存配置</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
export default {
  name: "RegionAuth",
  props: {
    visible: {
      type: Boolean,
      default: false
    }
  },
  data() {
    return {
      open: this.visible,
      title: "角色地域权限配置",
      selectedRoleId: null,
      selectedRole: null,
      regionSearch: '',
      roleTree: [
        {
          id: 1,
          label: "超级管理员",
          description: "拥有系统最高权限",
          regionCount: 12
        },
        {
          id: 2,
          label: "自治区级非遗管理员",
          description: "管理自治区级非遗事务",
          regionCount: 14
        },
        {
          id: 3,
          label: "市级非遗管理员",
          description: "管理市级非遗事务",
          regionCount: 8
        },
        {
          id: 4,
          label: "县级非遗管理员",
          description: "管理县级非遗事务",
          regionCount: 5
        },
        {
          id: 5,
          label: "乡级非遗管理员",
          description: "管理乡级非遗事务",
          regionCount: 3
        },
        {
          id: 6,
          label: "传承人",
          description: "非遗项目传承人",
          regionCount: 2
        },
        {
          id: 7,
          label: "普通公众",
          description: "普通用户",
          regionCount: 0
        }
      ],
      regionTree: [
        {
          id: 450000,
          code: "450000",
          label: "广西壮族自治区",
          children: [
            {
              id: 450100,
              code: "450100",
              label: "南宁市",
              children: [
                { id: 450102, code: "450102", label: "兴宁区" },
                { id: 450103, code: "450103", label: "青秀区" },
                { id: 450105, code: "450105", label: "江南区" },
                { id: 450106, code: "450106", label: "西乡塘区" },
                { id: 450107, code: "450107", label: "良庆区" },
                { id: 450108, code: "450108", label: "邕宁区" },
                { id: 450122, code: "450122", label: "武鸣区" },
                { id: 450123, code: "450123", label: "隆安县" },
                { id: 450124, code: "450124", label: "马山县" },
                { id: 450125, code: "450125", label: "上林县" },
                { id: 450126, code: "450126", label: "宾阳县" },
                { id: 450127, code: "450127", label: "横县" }
              ]
            },
            {
              id: 450200,
              code: "450200",
              label: "柳州市",
              children: [
                { id: 450202, code: "450202", label: "城中区" },
                { id: 450203, code: "450203", label: "鱼峰区" },
                { id: 450204, code: "450204", label: "柳南区" },
                { id: 450205, code: "450205", label: "柳北区" },
                { id: 450221, code: "450221", label: "柳江县" },
                { id: 450222, code: "450222", label: "柳城县" },
                { id: 450223, code: "450223", label: "鹿寨县" },
                { id: 450224, code: "450224", label: "融安县" },
                { id: 450225, code: "450225", label: "融水苗族自治县" },
                { id: 450226, code: "450226", label: "三江侗族自治县" }
              ]
            },
            {
              id: 450300,
              code: "450300",
              label: "桂林市",
              children: [
                { id: 450302, code: "450302", label: "秀峰区" },
                { id: 450303, code: "450303", label: "叠彩区" },
                { id: 450304, code: "450304", label: "象山区" },
                { id: 450305, code: "450305", label: "七星区" },
                { id: 450311, code: "450311", label: "雁山区" },
                { id: 450321, code: "450321", label: "阳朔县" },
                { id: 450322, code: "450322", label: "临桂县" },
                { id: 450323, code: "450323", label: "灵川县" },
                { id: 450324, code: "450324", label: "全州县" },
                { id: 450325, code: "450325", label: "兴安县" },
                { id: 450326, code: "450326", label: "永福县" },
                { id: 450327, code: "450327", label: "灌阳县" },
                { id: 450328, code: "450328", label: "龙胜各族自治县" },
                { id: 450329, code: "450329", label: "资源县" },
                { id: 450330, code: "450330", label: "平乐县" },
                { id: 450331, code: "450331", label: "恭城瑶族自治县" }
              ]
            }
          ]
        }
      ],
      form: {
        roleId: '',
        roleName: '',
        roleKey: '',
        regionIds: [],
        regionCodes: []
      },
      roleTreeProps: {
        label: 'label'
      },
      regionTreeProps: {
        label: 'label',
        children: 'children'
      }
    };
  },
  watch: {
    visible: {
      handler(val) {
        this.open = val;
      },
      immediate: true
    },
    regionSearch(val) {
      if (this.$refs.regionTree) {
        this.$refs.regionTree.filter(val);
      }
    }
  },
  methods: {
    handleRoleClick(data) {
      this.selectedRoleId = data.id;
      this.selectedRole = data;
      this.form.roleId = data.id;
      this.form.roleName = data.label;
      this.form.roleKey = data.label.toLowerCase().replace(/\s+/g, '_');
      // 模拟加载角色的地域权限
      this.loadRegionAuth(data.id);
    },
    loadRegionAuth(roleId) {
      // 模拟加载地域权限
      setTimeout(() => {
        // 这里应该从后端获取角色的地域权限
        // 现在模拟数据
        if (roleId === 1) {
          // 超级管理员拥有所有地域权限
          this.$refs.regionTree.setCheckedNodes(this.regionTree);
        } else if (roleId === 2) {
          // 自治区级管理员拥有所有地域权限
          this.$refs.regionTree.setCheckedNodes(this.regionTree);
        } else if (roleId === 3) {
          // 市级管理员拥有南宁市和柳州市的权限
          const nodes = this.regionTree[0].children.slice(0, 2);
          this.$refs.regionTree.setCheckedNodes(nodes);
        } else if (roleId === 4) {
          // 县级管理员拥有南宁市兴宁区和青秀区的权限
          const nodes = this.regionTree[0].children[0].children.slice(0, 2);
          this.$refs.regionTree.setCheckedNodes(nodes);
        } else {
          this.$refs.regionTree.setCheckedNodes([]);
        }
      }, 300);
    },
    handleAddRole() {
      this.$message.info('新增角色功能开发中');
    },
    handleEditRole() {
      this.$message.info('编辑角色功能开发中');
    },
    selectAllRegion() {
      if (this.$refs.regionTree) {
        this.$refs.regionTree.setCheckedNodes(this.regionTree);
      }
    },
    clearRegion() {
      if (this.$refs.regionTree) {
        this.$refs.regionTree.setCheckedNodes([]);
      }
    },
    filterRegionNode(value, data) {
      if (!value) return true;
      return data.label.toLowerCase().includes(value.toLowerCase());
    },
    submitForm() {
      if (!this.selectedRole) {
        this.$message.error('请先选择角色');
        return;
      }
      
      // 获取选中的地域节点
      const checkedNodes = this.$refs.regionTree.getCheckedNodes(true);
      this.form.regionIds = checkedNodes.map(node => node.id);
      this.form.regionCodes = checkedNodes.map(node => node.code);
      
      // 模拟提交
      this.$modal.confirm('确认保存地域权限配置吗？').then(() => {
        // 提交配置逻辑
        this.$modal.msgSuccess('保存成功');
        // 更新角色的地域数量
        const role = this.roleTree.find(r => r.id === this.selectedRoleId);
        if (role) {
          role.regionCount = this.form.regionIds.length;
        }
      });
    },
    cancel() {
      this.open = false;
      this.$emit('update:visible', false);
      this.reset();
    },
    reset() {
      this.selectedRoleId = null;
      this.selectedRole = null;
      this.regionSearch = '';
      this.form = {
        roleId: '',
        roleName: '',
        roleKey: '',
        regionIds: [],
        regionCodes: []
      };
      if (this.$refs.regionTree) {
        this.$refs.regionTree.setCheckedNodes([]);
      }
    }
  }
};
</script>

<style scoped>
.dialog-content {
  display: flex;
  gap: 20px;
  max-height: 600px;
  overflow: hidden;
}

.role-list-container {
  flex: 1;
  min-width: 200px;
  max-width: 300px;
  border-right: 1px solid #e4e7ed;
  padding-right: 20px;
  overflow-y: auto;
}

.role-list-container h3,
.region-auth-container h3 {
  margin-top: 0;
  margin-bottom: 15px;
  font-size: 16px;
  font-weight: bold;
  color: #303133;
}

.role-actions {
  margin-bottom: 15px;
  display: flex;
  gap: 10px;
}

.role-item {
  padding: 10px;
  border-radius: 4px;
  cursor: pointer;
  transition: all 0.3s;
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.role-item:hover {
  background: #f5f7fa;
}

.role-item.active {
  background: #ecf5ff;
  border-left: 4px solid #409EFF;
}

.region-auth-container {
  flex: 2;
  min-width: 400px;
  overflow-y: auto;
}

.empty-state {
  display: flex;
  align-items: center;
  justify-content: center;
  height: 400px;
}

.region-search {
  display: flex;
  gap: 10px;
  align-items: center;
  flex-wrap: wrap;
}

.dialog-footer {
  display: flex;
  justify-content: flex-end;
  gap: 10px;
}
</style>