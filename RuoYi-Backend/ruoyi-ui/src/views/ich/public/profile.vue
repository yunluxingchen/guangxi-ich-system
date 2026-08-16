<template>
  <div class="app-container">
    <el-row :gutter="20">
      <el-col :span="8">
        <el-card>
          <div class="profile-header">
            <el-avatar :size="80" :src="user.avatar" icon="el-icon-user-solid" />
            <h3>{{ user.nickName || user.userName }}</h3>
            <el-tag size="small">公众用户</el-tag>
          </div>
          <el-divider />
          <ul class="info-list">
            <li><i class="el-icon-user"></i> 用户名：{{ user.userName }}</li>
            <li><i class="el-icon-phone"></i> 手机号：{{ user.phonenumber || '未设置' }}</li>
            <li><i class="el-icon-message"></i> 邮　箱：{{ user.email || '未设置' }}</li>
            <li><i class="el-icon-time"></i> 注册时间：{{ user.createTime }}</li>
          </ul>
        </el-card>
      </el-col>
      <el-col :span="16">
        <el-card>
          <div slot="header"><span>修改个人信息</span></div>
          <el-form ref="form" :model="form" :rules="rules" label-width="80px">
            <el-form-item label="昵称" prop="nickName">
              <el-input v-model="form.nickName" placeholder="请输入昵称" />
            </el-form-item>
            <el-form-item label="手机号" prop="phonenumber">
              <el-input v-model="form.phonenumber" placeholder="请输入手机号" maxlength="11" />
            </el-form-item>
            <el-form-item label="邮箱" prop="email">
              <el-input v-model="form.email" placeholder="请输入邮箱" />
            </el-form-item>
            <el-form-item label="性别">
              <el-radio-group v-model="form.sex">
                <el-radio label="0">男</el-radio>
                <el-radio label="1">女</el-radio>
              </el-radio-group>
            </el-form-item>
            <el-form-item>
              <el-button type="primary" @click="handleSubmit">保存修改</el-button>
            </el-form-item>
          </el-form>
        </el-card>

      </el-col>
    </el-row>
  </div>
</template>

<script>
import { getUserProfile, updateUserProfile } from '@/api/system/user'

export default {
  name: 'PublicProfile',
  data() {
    return {
      user: {},
      form: {},
      rules: {
        nickName: [{ required: true, message: '请输入昵称', trigger: 'blur' }],
        phonenumber: [{ pattern: /^1[3-9]\d{9}$/, message: '请输入正确手机号', trigger: 'blur' }],
        email: [{ type: 'email', message: '请输入正确邮箱', trigger: 'blur' }]
      }
    }
  },
  created() {
    this.loadProfile()
  },
  methods: {
    loadProfile() {
      getUserProfile().then(res => {
        this.user = res.data
        this.form = { nickName: this.user.nickName, phonenumber: this.user.phonenumber, email: this.user.email, sex: this.user.sex }
      })
    },
    handleSubmit() {
      this.$refs.form.validate(valid => {
        if (valid) {
          updateUserProfile(this.form).then(() => {
            this.$modal.msgSuccess('修改成功')
            this.loadProfile()
          })
        }
      })
    }
  }
}
</script>

<style scoped>
.profile-header { text-align: center; padding: 20px 0 10px; }
.profile-header h3 { margin: 10px 0 6px; font-size: 18px; }
.info-list { list-style: none; padding: 0; margin: 0; }
.info-list li { padding: 8px 0; color: #606266; font-size: 14px; border-bottom: 1px solid #f2f6fc; }
.info-list li i { margin-right: 8px; color: #409eff; }
</style>
