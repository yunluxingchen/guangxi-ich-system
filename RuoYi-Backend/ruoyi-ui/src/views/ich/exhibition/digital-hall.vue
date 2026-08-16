<template>
  <div class="digital-hall">
    <!-- 顶部导航栏 -->
    <header class="header">
      <div class="container">
        <div class="header-content">
          <div class="logo">
            <h1>非遗数字展厅</h1>
          </div>
          <nav class="nav">
            <ul>
              <li><a href="#" class="active">数字展厅</a></li>
              <li><a href="#">非遗活动</a></li>
              <li><a href="#">个人中心</a></li>
            </ul>
          </nav>
          <div class="header-right">
            <el-input
              v-model="searchKeyword"
              placeholder="搜索非遗项目..."
              prefix-icon="el-icon-search"
              style="width: 200px; margin-right: 10px"
            />
            <el-button type="primary">管理后台</el-button>
            <el-dropdown>
              <el-button type="default" round>
                <i class="el-icon-user"></i>
              </el-button>
              <el-dropdown-menu slot="dropdown">
                <el-dropdown-item>登录</el-dropdown-item>
                <el-dropdown-item>注册</el-dropdown-item>
              </el-dropdown-menu>
            </el-dropdown>
          </div>
        </div>
      </div>
    </header>
    
    <!-- 英雄区 -->
    <section class="hero">
      <div class="container">
        <div class="hero-content">
          <h2>非遗数字展厅</h2>
          <p>探索中华优秀传统文化，感受非物质文化遗产的独特魅力</p>
        </div>
      </div>
    </section>
    
    <!-- 筛选条件 -->
    <section class="filter-section">
      <div class="container">
        <div class="filter-content">
          <div class="filter-label">筛选条件：</div>
          <el-select v-model="filterLevel" placeholder="全部级别" class="filter-select">
            <el-option label="全部级别" value="" />
            <el-option label="国家级" value="national" />
            <el-option label="自治区级" value="provincial" />
            <el-option label="市级" value="municipal" />
            <el-option label="县级" value="county" />
          </el-select>
          <el-select v-model="filterCategory" placeholder="全部类别" class="filter-select">
            <el-option label="全部类别" value="" />
            <el-option label="民间文学" value="literature" />
            <el-option label="传统音乐" value="music" />
            <el-option label="传统舞蹈" value="dance" />
            <el-option label="传统戏剧" value="drama" />
            <el-option label="曲艺" value="quyi" />
            <el-option label="传统体育、游艺与杂技" value="sports" />
            <el-option label="传统美术" value="art" />
            <el-option label="传统技艺" value="craft" />
            <el-option label="传统医药" value="medicine" />
            <el-option label="民俗" value="folk" />
          </el-select>
          <el-select v-model="filterRegion" placeholder="全部地区" class="filter-select">
            <el-option label="全部地区" value="" />
            <el-option label="南宁市" value="nanning" />
            <el-option label="柳州市" value="liuzhou" />
            <el-option label="桂林市" value="guilin" />
            <el-option label="梧州市" value="wuzhou" />
            <el-option label="北海市" value="beihai" />
            <el-option label="防城港市" value="fangchenggang" />
            <el-option label="钦州市" value="qinzhou" />
            <el-option label="贵港市" value="guigang" />
            <el-option label="玉林市" value="yulin" />
            <el-option label="百色市" value="baise" />
            <el-option label="贺州市" value="hezhou" />
            <el-option label="河池市" value="hechi" />
            <el-option label="来宾市" value="laibin" />
            <el-option label="崇左市" value="chongzuo" />
          </el-select>
          <el-button type="primary" class="filter-btn" @click="filterProjects">筛选</el-button>
          <el-button type="default" class="filter-btn" @click="resetFilter">重置</el-button>
        </div>
      </div>
    </section>
    
    <!-- 搜索结果 -->
    <section class="result-section" v-if="searchKeyword || filterLevel || filterCategory || filterRegion">
      <div class="container">
        <div class="result-content">
          <h3>搜索结果</h3>
          <p v-if="projects.length === 0">没有找到符合条件的项目</p>
        </div>
      </div>
    </section>
    
    <!-- 非遗项目展示 -->
    <section class="projects-section">
      <div class="container">
        <div class="projects-grid">
          <div class="project-card" v-for="project in projects" :key="project.id">
            <div class="project-image">
              <img :src="project.image" :alt="project.title" />
              <div class="project-level">
                <el-tag :type="getLevelType(project.level)">{{ project.levelText }}</el-tag>
              </div>
              <div class="project-views">
                <i class="el-icon-view"></i> {{ project.views }}
              </div>
            </div>
            <div class="project-content">
              <h3 class="project-title">{{ project.title }}</h3>
              <div class="project-meta">
                <span class="project-category">{{ project.category }}</span>
                <span class="project-region">{{ project.region }}</span>
              </div>
              <p class="project-description">{{ project.description }}</p>
              <el-button type="primary" size="small" class="project-btn" @click="viewProject(project.id)">
                查看详情
              </el-button>
            </div>
          </div>
        </div>
        
        <!-- 分页 -->
        <div class="pagination">
          <el-pagination
            @size-change="handleSizeChange"
            @current-change="handleCurrentChange"
            :current-page="pagination.current"
            :page-sizes="[12, 24, 36, 48]"
            :page-size="pagination.size"
            layout="total, sizes, prev, pager, next, jumper"
            :total="total"
          />
        </div>
      </div>
    </section>
  </div>
</template>

<script>
export default {
  name: "DigitalHall",
  data() {
    return {
      searchKeyword: '',
      filterLevel: '',
      filterCategory: '',
      filterRegion: '',
      projects: [
        {
          id: 1,
          title: "瑶族长鼓舞",
          image: "https://via.placeholder.com/300x200?text=瑶族长鼓舞",
          level: "national",
          levelText: "国家级",
          category: "传统舞蹈",
          region: "广西壮族自治区",
          description: "瑶族长鼓舞是瑶族人民在长期生产生活中创造的传统舞蹈，是瑶文化的重要组成部分。",
          views: 217
        },
        {
          id: 2,
          title: "壮锦织造技艺",
          image: "https://via.placeholder.com/300x200?text=壮锦织造技艺",
          level: "national",
          levelText: "国家级",
          category: "传统技艺",
          region: "广西壮族自治区",
          description: "壮锦是壮族传统的手工锦缎，与云锦、蜀锦、宋锦并称为中国四大名锦。壮锦织造技艺历史悠久，工艺精湛。",
          views: 298
        },
        {
          id: 3,
          title: "刘三姐歌谣",
          image: "https://via.placeholder.com/300x200?text=刘三姐歌谣",
          level: "provincial",
          levelText: "自治区级",
          category: "民间文学",
          region: "广西壮族自治区",
          description: "刘三姐歌谣是流传于广西壮族地区的民间歌谣，以传说中的歌仙刘三姐为主角。刘三姐歌谣内容丰富，形式多样。",
          views: 267
        },
        {
          id: 4,
          title: "桂林米粉制作技艺",
          image: "https://via.placeholder.com/300x200?text=桂林米粉制作技艺",
          level: "municipal",
          levelText: "市级",
          category: "传统技艺",
          region: "桂林市",
          description: "桂林米粉是广西桂林地区传统的特色小吃，以其'白、嫩、爽、香'的独特风味享誉海内外。",
          views: 389
        },
        {
          id: 5,
          title: "侗族大歌",
          image: "https://via.placeholder.com/300x200?text=侗族大歌",
          level: "national",
          levelText: "国家级",
          category: "传统音乐",
          region: "广西壮族自治区",
          description: "侗族大歌是侗族地区一种多声部、无指挥、无伴奏、自然合声的民间合唱形式，是中国民间音乐的瑰宝。",
          views: 425
        },
        {
          id: 6,
          title: "壮族铜鼓技艺",
          image: "https://via.placeholder.com/300x200?text=壮族铜鼓技艺",
          level: "national",
          levelText: "国家级",
          category: "传统技艺",
          region: "广西壮族自治区",
          description: "壮族铜鼓是广西壮族人民珍贵的文化遗产，被誉为'铜鼓之乡'的象征。铜鼓不仅是一种乐器，更是壮族文化的重要载体。",
          views: 342
        }
      ],
      total: 6,
      pagination: {
        current: 1,
        size: 12
      }
    };
  },
  methods: {
    getLevelType(level) {
      switch (level) {
        case 'national': return 'danger';
        case 'provincial': return 'warning';
        case 'municipal': return 'primary';
        case 'county': return 'success';
        default: return 'info';
      }
    },
    viewProject(id) {
      // 跳转到项目详情页
      this.$router.push(`/ich/exhibition/${id}`);
    },
    handleSizeChange(size) {
      this.pagination.size = size;
      this.getProjects();
    },
    handleCurrentChange(current) {
      this.pagination.current = current;
      this.getProjects();
    },
    getProjects() {
      // 模拟获取项目列表
      this.loading = true;
      setTimeout(() => {
        this.loading = false;
      }, 500);
    },
    filterProjects() {
      // 模拟筛选项目
      this.loading = true;
      setTimeout(() => {
        // 这里可以根据筛选条件过滤数据
        this.loading = false;
        this.$message.success('筛选成功');
      }, 500);
    },
    resetFilter() {
      this.searchKeyword = '';
      this.filterLevel = '';
      this.filterCategory = '';
      this.filterRegion = '';
      this.getProjects();
      this.$message.success('筛选条件已重置');
    }
  },
  created() {
    this.getProjects();
  }
};
</script>

<style scoped>
.digital-hall {
  min-height: 100vh;
  background: #f5f7fa;
}

.header {
  background: white;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
  position: sticky;
  top: 0;
  z-index: 100;
}

.container {
  width: 1200px;
  margin: 0 auto;
  padding: 0 20px;
}

.header-content {
  display: flex;
  justify-content: space-between;
  align-items: center;
  height: 80px;
}

.logo h1 {
  margin: 0;
  font-size: 24px;
  font-weight: bold;
  color: #409EFF;
}

.nav ul {
  display: flex;
  list-style: none;
  margin: 0;
  padding: 0;
  gap: 30px;
}

.nav a {
  text-decoration: none;
  color: #303133;
  font-size: 16px;
  transition: all 0.3s;
  padding: 8px 0;
  position: relative;
}

.nav a:hover,
.nav a.active {
  color: #409EFF;
}

.nav a.active::after {
  content: '';
  position: absolute;
  bottom: 0;
  left: 0;
  width: 100%;
  height: 2px;
  background: #409EFF;
}

.header-right {
  display: flex;
  align-items: center;
  gap: 15px;
}

.hero {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  padding: 60px 0;
  text-align: center;
}

.hero h2 {
  margin: 0 0 20px 0;
  font-size: 36px;
  font-weight: bold;
}

.hero p {
  margin: 0;
  font-size: 18px;
  opacity: 0.9;
}

.filter-section {
  background: white;
  padding: 20px 0;
  border-bottom: 1px solid #e4e7ed;
}

.filter-content {
  display: flex;
  align-items: center;
  gap: 15px;
}

.filter-label {
  font-weight: bold;
  color: #303133;
}

.filter-select {
  width: 150px;
}

.filter-btn {
  margin-left: 20px;
}

.projects-section {
  padding: 40px 0;
}

.projects-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
  gap: 30px;
  margin-bottom: 40px;
}

.project-card {
  background: white;
  border-radius: 8px;
  overflow: hidden;
  box-shadow: 0 2px 12px 0 rgba(0, 0, 0, 0.1);
  transition: all 0.3s;
}

.project-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 4px 16px 0 rgba(0, 0, 0, 0.15);
}

.project-image {
  position: relative;
  height: 200px;
  overflow: hidden;
}

.project-image img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  transition: transform 0.3s;
}

.project-card:hover .project-image img {
  transform: scale(1.05);
}

.project-level {
  position: absolute;
  top: 10px;
  left: 10px;
}

.project-views {
  position: absolute;
  bottom: 10px;
  right: 10px;
  background: rgba(0, 0, 0, 0.6);
  color: white;
  padding: 4px 8px;
  border-radius: 12px;
  font-size: 12px;
}

.project-content {
  padding: 20px;
}

.project-title {
  font-size: 18px;
  font-weight: bold;
  margin: 0 0 10px 0;
  color: #303133;
}

.project-meta {
  display: flex;
  gap: 10px;
  margin-bottom: 10px;
  font-size: 14px;
  color: #909399;
}

.project-description {
  font-size: 14px;
  line-height: 1.6;
  color: #606266;
  margin: 0 0 15px 0;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

.project-btn {
  width: 100%;
}

.pagination {
  display: flex;
  justify-content: center;
  margin-top: 40px;
}

.result-section {
  background: white;
  padding: 20px 0;
  border-bottom: 1px solid #e4e7ed;
}

.result-content h3 {
  margin: 0 0 10px 0;
  font-size: 16px;
  font-weight: bold;
  color: #303133;
}

.result-content p {
  margin: 0;
  color: #909399;
  font-size: 14px;
}

@media (max-width: 1200px) {
  .container {
    width: 960px;
  }
  
  .projects-grid {
    grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
  }
}

@media (max-width: 992px) {
  .container {
    width: 720px;
  }
  
  .projects-grid {
    grid-template-columns: repeat(auto-fill, minmax(340px, 1fr));
  }
  
  .header-content {
    flex-wrap: wrap;
    height: auto;
    padding: 15px 0;
  }
  
  .nav {
    order: 3;
    width: 100%;
    margin-top: 15px;
  }
  
  .nav ul {
    justify-content: center;
  }
}

@media (max-width: 768px) {
  .container {
    width: 100%;
  }
  
  .projects-grid {
    grid-template-columns: 1fr;
  }
  
  .filter-content {
    flex-wrap: wrap;
  }
  
  .hero h2 {
    font-size: 28px;
  }
  
  .hero p {
    font-size: 16px;
  }
}
</style>