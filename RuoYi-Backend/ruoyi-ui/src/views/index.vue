<template>
  <div class="app-container home">
    <el-row :gutter="20" class="welcome-row">
      <el-col :span="24">
        <div class="welcome-card">
          <div class="welcome-content">
            <h1 class="welcome-title">广西非物质文化遗产资源管理系统</h1>
            <p class="welcome-desc">传承民族文化，守护非遗瑰宝</p>
          </div>
        </div>
      </el-col>
    </el-row>

    <el-row :gutter="20" class="stats-row">
      <el-col :xs="24" :sm="12" :md="6">
        <el-card class="stat-card" shadow="hover" @click="goToPage('/ich/project')">
          <div class="stat-icon" style="background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);">
            <i class="el-icon-document"></i>
          </div>
          <div class="stat-info">
            <div class="stat-value">{{ overview.totalCount || 0 }}</div>
            <div class="stat-label">非遗项目总数</div>
          </div>
        </el-card>
      </el-col>
      <el-col :xs="24" :sm="12" :md="6">
        <el-card class="stat-card" shadow="hover" @click="goToPage('/ich/project')">
          <div class="stat-icon" style="background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);">
            <i class="el-icon-success"></i>
          </div>
          <div class="stat-info">
            <div class="stat-value">{{ overview.publishedCount || 0 }}</div>
            <div class="stat-label">已发布项目</div>
          </div>
        </el-card>
      </el-col>
      <el-col :xs="24" :sm="12" :md="6">
        <el-card class="stat-card" shadow="hover" @click="goToPage('/ich/project')">
          <div class="stat-icon" style="background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);">
            <i class="el-icon-date"></i>
          </div>
          <div class="stat-info">
            <div class="stat-value">{{ overview.pendingCount || 0 }}</div>
            <div class="stat-label">审核中项目</div>
          </div>
        </el-card>
      </el-col>
      <el-col :xs="24" :sm="12" :md="6">
        <el-card class="stat-card" shadow="hover" @click="goToPage('/ich/activity')">
          <div class="stat-icon" style="background: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%);">
            <i class="el-icon-s-custom"></i>
          </div>
          <div class="stat-info">
            <div class="stat-value">{{ overview.activityCount || 0 }}</div>
            <div class="stat-label">活动数量</div>
          </div>
        </el-card>
      </el-col>
    </el-row>

    <el-row :gutter="20" class="info-row">
      <el-col :xs="24" :md="12">
        <el-card class="info-card" shadow="hover">
          <div slot="header" class="clearfix">
            <span class="card-title">系统简介</span>
          </div>
          <div class="info-content">
            <p>
              广西非物质文化遗产资源管理系统是一个集项目申报、审核、展示、传承于一体的综合性管理平台，
              旨在更好地保护和传承广西的非物质文化遗产资源。
            </p>
            <div class="info-tags">
              <el-tag type="primary">项目管理</el-tag>
              <el-tag type="success">活动组织</el-tag>
              <el-tag type="warning">传承人记录</el-tag>
              <el-tag type="danger">数据统计</el-tag>
            </div>
          </div>
        </el-card>
      </el-col>
      <el-col :xs="24" :md="12">
        <el-card class="info-card" shadow="hover">
          <div slot="header" class="clearfix">
            <span class="card-title">非遗小贴士</span>
          </div>
          <div class="tip-content">
            <el-timeline>
              <el-timeline-item
                v-for="(tip, index) in tips"
                :key="index"
                :timestamp="tip.date"
                placement="top"
                :type="tip.type">
                {{ tip.content }}
              </el-timeline-item>
            </el-timeline>
          </div>
        </el-card>
      </el-col>
    </el-row>
  </div>
</template>

<script>
import { getStatistics } from "@/api/ich/statistics";

export default {
  name: "Index",
  data() {
    return {
      version: "3.8.7",
      overview: {
        totalCount: 0,
        publishedCount: 0,
        pendingCount: 0,
        activityCount: 0
      },
      tips: [
        {
          date: "2024-01-15",
          content: "壮族铜鼓习俗入选国家级非物质文化遗产名录",
          type: "primary"
        },
        {
          date: "2024-02-20",
          content: "桂剧艺术展演活动成功举办",
          type: "success"
        },
        {
          date: "2024-03-10",
          content: "壮锦织造技艺培训班即将开班",
          type: "warning"
        }
      ]
    };
  },
  created() {
    this.loadStatistics();
  },
  methods: {
    loadStatistics() {
      getStatistics().then(response => {
        this.overview = response.data || {};
      }).catch(() => {});
    },
    goToPage(path) {
      this.$router.push(path);
    },
    goTarget(href) {
      window.open(href, "_blank");
    }
  }
};
</script>

<style lang="scss" scoped>
.home {
  padding: 20px;
  
  .welcome-row {
    margin-bottom: 20px;
    
    .welcome-card {
      background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
      border-radius: 12px;
      padding: 40px;
      color: white;
      
      .welcome-content {
        text-align: center;
        
        .welcome-title {
          font-size: 32px;
          font-weight: bold;
          margin: 0 0 15px 0;
          text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.2);
        }
        
        .welcome-desc {
          font-size: 18px;
          margin: 0;
          opacity: 0.9;
        }
      }
    }
  }
  
  .stats-row {
    margin-bottom: 20px;
    
    .stat-card {
      cursor: pointer;
      transition: all 0.3s;
      
      &:hover {
        transform: translateY(-5px);
      }
      
      .stat-icon {
        width: 60px;
        height: 60px;
        border-radius: 12px;
        display: flex;
        align-items: center;
        justify-content: center;
        float: left;
        margin-right: 20px;
        
        i {
          font-size: 30px;
          color: white;
        }
      }
      
      .stat-info {
        overflow: hidden;
        
        .stat-value {
          font-size: 32px;
          font-weight: bold;
          color: #303133;
          line-height: 1.2;
        }
        
        .stat-label {
          font-size: 14px;
          color: #909399;
          margin-top: 8px;
        }
      }
    }
  }
  
  .info-row {
    .info-card {
      .card-title {
        font-size: 16px;
        font-weight: bold;
        color: #303133;
      }
      
      .info-content {
        p {
          color: #606266;
          line-height: 1.8;
          margin-bottom: 20px;
        }
        
        .info-tags {
          .el-tag {
            margin-right: 10px;
            margin-bottom: 10px;
          }
        }
      }
      
      .tip-content {
        ::v-deep .el-timeline-item__wrapper {
          padding-bottom: 20px;
        }
      }
    }
  }
}
</style>
