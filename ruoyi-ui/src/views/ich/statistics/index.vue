<template>
  <div class="app-container statistics-container">
    <el-row :gutter="20" class="stats-overview">
      <el-col :xs="24" :sm="12" :md="6">
        <el-card class="stat-card" shadow="hover">
          <div class="stat-icon" style="background: #409EFF;">
            <el-icon><Collection /></el-icon>
          </div>
          <div class="stat-info">
            <div class="stat-value">{{ overview.totalCount || 0 }}</div>
            <div class="stat-label">非遗项目总数</div>
          </div>
        </el-card>
      </el-col>
      <el-col :xs="24" :sm="12" :md="6">
        <el-card class="stat-card" shadow="hover">
          <div class="stat-icon" style="background: #67C23A;">
            <el-icon><CircleCheck /></el-icon>
          </div>
          <div class="stat-info">
            <div class="stat-value">{{ overview.publishedCount || 0 }}</div>
            <div class="stat-label">已发布项目</div>
          </div>
        </el-card>
      </el-col>
      <el-col :xs="24" :sm="12" :md="6">
        <el-card class="stat-card" shadow="hover">
          <div class="stat-icon" style="background: #E6A23C;">
            <el-icon><Timer /></el-icon>
          </div>
          <div class="stat-info">
            <div class="stat-value">{{ overview.pendingCount || 0 }}</div>
            <div class="stat-label">审核中项目</div>
          </div>
        </el-card>
      </el-col>
      <el-col :xs="24" :sm="12" :md="6">
        <el-card class="stat-card" shadow="hover">
          <div class="stat-icon" style="background: #F56C6C;">
            <el-icon><View /></el-icon>
          </div>
          <div class="stat-info">
            <div class="stat-value">{{ totalViews || 0 }}</div>
            <div class="stat-label">总浏览量</div>
          </div>
        </el-card>
      </el-col>
    </el-row>

    <el-row :gutter="20" class="chart-row">
      <el-col :xs="24" :lg="12">
        <el-card class="chart-card" shadow="hover">
          <template #header>
            <div class="card-header">
              <span>广西各市非遗项目分布</span>
              <el-button link type="primary" @click="exportChart('region')">导出</el-button>
            </div>
          </template>
          <div ref="regionChart" class="chart-container"></div>
        </el-card>
      </el-col>
      <el-col :xs="24" :lg="12">
        <el-card class="chart-card" shadow="hover">
          <template #header>
            <div class="card-header">
              <span>非遗类别占比</span>
              <el-button link type="primary" @click="exportChart('category')">导出</el-button>
            </div>
          </template>
          <div ref="categoryChart" class="chart-container"></div>
        </el-card>
      </el-col>
    </el-row>

    <el-row :gutter="20" class="chart-row">
      <el-col :xs="24" :lg="12">
        <el-card class="chart-card" shadow="hover">
          <template #header>
            <div class="card-header">
              <span>年度申报趋势</span>
              <el-button link type="primary" @click="exportChart('year')">导出</el-button>
            </div>
          </template>
          <div ref="yearChart" class="chart-container"></div>
        </el-card>
      </el-col>
      <el-col :xs="24" :lg="12">
        <el-card class="chart-card" shadow="hover">
          <template #header>
            <div class="card-header">
              <span>热门项目排行TOP10</span>
              <el-button link type="primary" @click="exportChart('hot')">导出</el-button>
            </div>
          </template>
          <div ref="hotChart" class="chart-container"></div>
        </el-card>
      </el-col>
    </el-row>
  </div>
</template>

<script setup name="IchStatistics">
import * as echarts from 'echarts';
import { getStatistics, getByRegion, getByCategory, getByYear, getHotProjects } from "@/api/ich/statistics";

const { proxy } = getCurrentInstance();

const overview = ref({});
const totalViews = ref(0);
const regionChart = ref(null);
const categoryChart = ref(null);
const yearChart = ref(null);
const hotChart = ref(null);

let regionChartInstance = null;
let categoryChartInstance = null;
let yearChartInstance = null;
let hotChartInstance = null;

/** 获取统计概览 */
function getOverview() {
  getStatistics().then(response => {
    overview.value = response.data;
  });
}

/** 初始化地区分布图表 */
function initRegionChart(data) {
  if (!regionChart.value) return;
  
  regionChartInstance = echarts.init(regionChart.value);
  
  const option = {
    tooltip: {
      trigger: 'axis',
      axisPointer: { type: 'shadow' }
    },
    grid: {
      left: '3%',
      right: '4%',
      bottom: '3%',
      containLabel: true
    },
    xAxis: {
      type: 'category',
      data: data.map(item => item.regionName || item.regionCode),
      axisLabel: {
        rotate: 45,
        interval: 0
      }
    },
    yAxis: {
      type: 'value',
      name: '项目数量'
    },
    series: [{
      data: data.map(item => item.count),
      type: 'bar',
      itemStyle: {
        color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
          { offset: 0, color: '#83bff6' },
          { offset: 0.5, color: '#188df0' },
          { offset: 1, color: '#188df0' }
        ])
      },
      emphasis: {
        itemStyle: {
          color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
            { offset: 0, color: '#2378f7' },
            { offset: 0.7, color: '#2378f7' },
            { offset: 1, color: '#83bff6' }
          ])
        }
      }
    }]
  };
  
  regionChartInstance.setOption(option);
}

/** 初始化类别占比图表 */
function initCategoryChart(data) {
  if (!categoryChart.value) return;
  
  categoryChartInstance = echarts.init(categoryChart.value);
  
  const option = {
    tooltip: {
      trigger: 'item',
      formatter: '{a} <br/>{b}: {c} ({d}%)'
    },
    legend: {
      orient: 'vertical',
      left: 'left',
      top: 'center'
    },
    series: [{
      name: '非遗类别',
      type: 'pie',
      radius: ['40%', '70%'],
      avoidLabelOverlap: false,
      itemStyle: {
        borderRadius: 10,
        borderColor: '#fff',
        borderWidth: 2
      },
      label: {
        show: false,
        position: 'center'
      },
      emphasis: {
        label: {
          show: true,
          fontSize: 20,
          fontWeight: 'bold'
        }
      },
      labelLine: {
        show: false
      },
      data: data.map(item => ({
        name: item.categoryName || item.projectCategory,
        value: item.count
      }))
    }]
  };
  
  categoryChartInstance.setOption(option);
}

/** 初始化年度趋势图表 */
function initYearChart(data) {
  if (!yearChart.value) return;
  
  yearChartInstance = echarts.init(yearChart.value);
  
  const option = {
    tooltip: {
      trigger: 'axis'
    },
    grid: {
      left: '3%',
      right: '4%',
      bottom: '3%',
      containLabel: true
    },
    xAxis: {
      type: 'category',
      boundaryGap: false,
      data: data.map(item => item.year)
    },
    yAxis: {
      type: 'value',
      name: '申报数量'
    },
    series: [{
      name: '申报数量',
      type: 'line',
      smooth: true,
      data: data.map(item => item.count),
      areaStyle: {
        color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
          { offset: 0, color: 'rgba(64, 158, 255, 0.3)' },
          { offset: 1, color: 'rgba(64, 158, 255, 0.05)' }
        ])
      },
      itemStyle: {
        color: '#409EFF'
      }
    }]
  };
  
  yearChartInstance.setOption(option);
}

/** 初始化热门项目图表 */
function initHotChart(data) {
  if (!hotChart.value) return;
  
  hotChartInstance = echarts.init(hotChart.value);
  
  const option = {
    tooltip: {
      trigger: 'axis',
      axisPointer: { type: 'shadow' }
    },
    grid: {
      left: '3%',
      right: '4%',
      bottom: '3%',
      containLabel: true
    },
    xAxis: {
      type: 'value',
      name: '浏览次数'
    },
    yAxis: {
      type: 'category',
      data: data.map(item => item.projectName).reverse(),
      axisLabel: {
        width: 150,
        overflow: 'truncate'
      }
    },
    series: [{
      name: '浏览次数',
      type: 'bar',
      data: data.map(item => item.viewCount).reverse(),
      itemStyle: {
        color: new echarts.graphic.LinearGradient(1, 0, 0, 0, [
          { offset: 0, color: '#f56c6c' },
          { offset: 1, color: '#fbc4c4' }
        ])
      }
    }]
  };
  
  hotChartInstance.setOption(option);
}

/** 获取图表数据 */
function getChartData() {
  // 地区分布
  getByRegion().then(response => {
    initRegionChart(response.data);
  });
  
  // 类别占比
  getByCategory().then(response => {
    initCategoryChart(response.data);
  });
  
  // 年度趋势
  getByYear().then(response => {
    initYearChart(response.data);
  });
  
  // 热门项目
  getHotProjects().then(response => {
    initHotChart(response.data);
    // 计算总浏览量
    totalViews.value = response.data.reduce((sum, item) => sum + (item.viewCount || 0), 0);
  });
}

/** 导出图表 */
function exportChart(type) {
  let chartInstance = null;
  switch(type) {
    case 'region': chartInstance = regionChartInstance; break;
    case 'category': chartInstance = categoryChartInstance; break;
    case 'year': chartInstance = yearChartInstance; break;
    case 'hot': chartInstance = hotChartInstance; break;
  }
  
  if (chartInstance) {
    const url = chartInstance.getDataURL({
      type: 'png',
      pixelRatio: 2,
      backgroundColor: '#fff'
    });
    const link = document.createElement('a');
    link.download = `统计图表_${type}_${new Date().getTime()}.png`;
    link.href = url;
    document.body.appendChild(link);
    link.click();
    document.body.removeChild(link);
  }
}

/** 窗口大小改变时重新渲染图表 */
function handleResize() {
  regionChartInstance && regionChartInstance.resize();
  categoryChartInstance && categoryChartInstance.resize();
  yearChartInstance && yearChartInstance.resize();
  hotChartInstance && hotChartInstance.resize();
}

onMounted(() => {
  getOverview();
  getChartData();
  window.addEventListener('resize', handleResize);
});

onUnmounted(() => {
  window.removeEventListener('resize', handleResize);
  regionChartInstance && regionChartInstance.dispose();
  categoryChartInstance && categoryChartInstance.dispose();
  yearChartInstance && yearChartInstance.dispose();
  hotChartInstance && hotChartInstance.dispose();
});
</script>

<style scoped lang="scss">
.statistics-container {
  background-color: #f5f7fa;
  min-height: 100vh;
  padding: 20px;
}

.stats-overview {
  margin-bottom: 20px;

  .stat-card {
    .el-card__body {
      display: flex;
      align-items: center;
      padding: 20px;
    }

    .stat-icon {
      width: 60px;
      height: 60px;
      border-radius: 50%;
      display: flex;
      align-items: center;
      justify-content: center;
      margin-right: 15px;

      .el-icon {
        font-size: 30px;
        color: #fff;
      }
    }

    .stat-info {
      .stat-value {
        font-size: 28px;
        font-weight: bold;
        color: #303133;
        margin-bottom: 5px;
      }

      .stat-label {
        font-size: 14px;
        color: #909399;
      }
    }
  }
}

.chart-row {
  margin-bottom: 20px;
}

.chart-card {
  .card-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
  }

  .chart-container {
    height: 350px;
  }
}
</style>
