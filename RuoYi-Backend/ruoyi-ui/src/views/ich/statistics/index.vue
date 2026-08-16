<template>
  <div class="app-container statistics-page">
    <!-- 概览卡片区域 -->
    <el-row :gutter="20" class="overview-row">
      <el-col :xs="12" :sm="12" :md="6" :lg="6">
        <el-card shadow="hover" class="stat-card" body-style="padding: 0">
          <div class="stat-card__inner stat-card--primary">
            <div class="stat-card__icon-wrap">
              <i class="el-icon-folder-opened"></i>
            </div>
            <div class="stat-card__info">
              <div class="stat-card__value">{{ overview.totalCount || 0 }}</div>
              <div class="stat-card__label">项目总数</div>
            </div>
          </div>
        </el-card>
      </el-col>
      <el-col :xs="12" :sm="12" :md="6" :lg="6">
        <el-card shadow="hover" class="stat-card" body-style="padding: 0">
          <div class="stat-card__inner stat-card--success">
            <div class="stat-card__icon-wrap">
              <i class="el-icon-circle-check"></i>
            </div>
            <div class="stat-card__info">
              <div class="stat-card__value">{{ overview.publishedCount || 0 }}</div>
              <div class="stat-card__label">已发布</div>
            </div>
          </div>
        </el-card>
      </el-col>
      <el-col :xs="12" :sm="12" :md="6" :lg="6">
        <el-card shadow="hover" class="stat-card" body-style="padding: 0">
          <div class="stat-card__inner stat-card--warning">
            <div class="stat-card__icon-wrap">
              <i class="el-icon-time"></i>
            </div>
            <div class="stat-card__info">
              <div class="stat-card__value">{{ overview.pendingCount || 0 }}</div>
              <div class="stat-card__label">审核中</div>
            </div>
          </div>
        </el-card>
      </el-col>
      <el-col :xs="12" :sm="12" :md="6" :lg="6">
        <el-card shadow="hover" class="stat-card" body-style="padding: 0">
          <div class="stat-card__inner stat-card--info">
            <div class="stat-card__icon-wrap">
              <i class="el-icon-edit-outline"></i>
            </div>
            <div class="stat-card__info">
              <div class="stat-card__value">{{ overview.draftCount || 0 }}</div>
              <div class="stat-card__label">草稿</div>
            </div>
          </div>
        </el-card>
      </el-col>
    </el-row>

    <!-- 图表区域 第一行：地区分布 + 类别占比 -->
    <el-row :gutter="20" class="chart-row">
      <el-col :xs="24" :sm="24" :md="12" :lg="12">
        <el-card shadow="hover" class="chart-card">
          <div slot="header" class="chart-card__header">
            <i class="el-icon-s-data"></i>
            <span>地区分布柱状图</span>
          </div>
          <div ref="regionChart" class="chart-container"></div>
        </el-card>
      </el-col>
      <el-col :xs="24" :sm="24" :md="12" :lg="12">
        <el-card shadow="hover" class="chart-card">
          <div slot="header" class="chart-card__header">
            <i class="el-icon-pie-chart"></i>
            <span>类别占比饼图</span>
          </div>
          <div ref="categoryChart" class="chart-container"></div>
        </el-card>
      </el-col>
    </el-row>

    <!-- 图表区域 第二行：年度趋势 + 热门项目排行 -->
    <el-row :gutter="20" class="chart-row">
      <el-col :xs="24" :sm="24" :md="12" :lg="12">
        <el-card shadow="hover" class="chart-card">
          <div slot="header" class="chart-card__header">
            <i class="el-icon-trend-charts"></i>
            <span>年度趋势折线图</span>
          </div>
          <div ref="yearChart" class="chart-container"></div>
        </el-card>
      </el-col>
      <el-col :xs="24" :sm="24" :md="12" :lg="12">
        <el-card shadow="hover" class="chart-card">
          <div slot="header" class="chart-card__header">
            <i class="el-icon-trophy"></i>
            <span>热门项目排行榜</span>
          </div>
          <div ref="hotChart" class="chart-container"></div>
        </el-card>
      </el-col>
    </el-row>
  </div>
</template>

<script>
import * as echarts from "echarts";
import {
  getStatistics,
  getByRegion,
  getByCategory,
  getByYear,
  getHotProjects
} from "@/api/ich/statistics";

export default {
  name: "IchStatistics",
  data() {
    return {
      overview: {},
      regionChart: null,
      categoryChart: null,
      yearChart: null,
      hotChart: null
    };
  },
  mounted() {
    this.loadData();
    this.__resizeHandler = () => {
      if (this.regionChart) this.regionChart.resize();
      if (this.categoryChart) this.categoryChart.resize();
      if (this.yearChart) this.yearChart.resize();
      if (this.hotChart) this.hotChart.resize();
    };
    window.addEventListener("resize", this.__resizeHandler);
  },
  beforeDestroy() {
    window.removeEventListener("resize", this.__resizeHandler);
    if (this.regionChart) this.regionChart.dispose();
    if (this.categoryChart) this.categoryChart.dispose();
    if (this.yearChart) this.yearChart.dispose();
    if (this.hotChart) this.hotChart.dispose();
  },
  methods: {
    loadData() {
      getStatistics().then(res => {
        this.overview = res.data || {};
      });
      getByRegion().then(res => {
        this.initRegionChart(res.data || []);
      });
      getByCategory().then(res => {
        this.initCategoryChart(res.data || []);
      });
      getByYear().then(res => {
        this.initYearChart(res.data || []);
      });
      getHotProjects().then(res => {
        this.initHotChart(res.data || []);
      });
    },

    initRegionChart(data) {
      this.regionChart = echarts.init(this.$refs.regionChart);
      const palette = ["#409EFF", "#67C23A", "#E6A23C", "#F56C6C", "#909399", "#00C6FB", "#6554C0", "#FF6F61", "#36B37E", "#FFAB00"];
      const shortNames = data.map(d => {
        let n = d.name || '';
        return n.replace(/^广西/, '');
      });
      this.regionChart.setOption({
        tooltip: {
          trigger: "axis",
          axisPointer: { type: "shadow" },
          backgroundColor: "rgba(50, 50, 50, 0.9)",
          textStyle: { color: "#fff" },
          formatter: function(params) {
            const p = params[0];
            return data[p.dataIndex].name + '<br/>' + p.seriesName + ': ' + p.value;
          }
        },
        grid: { left: "3%", right: "4%", top: "10%", bottom: "12%", containLabel: true },
        xAxis: {
          type: "category",
          data: shortNames,
          axisLabel: { rotate: 25, interval: 0, fontSize: 12, color: "#606266" },
          axisTick: { alignWithLabel: true },
          axisLine: { lineStyle: { color: "#DCDFE6" } }
        },
        yAxis: {
          type: "value",
          minInterval: 1,
          axisLine: { show: false },
          axisTick: { show: false },
          splitLine: { lineStyle: { color: "#EBEEF5", type: "dashed" } },
          axisLabel: { color: "#909399" }
        },
        series: [
          {
            name: "项目数量",
            type: "bar",
            data: data.map((d, i) => ({
              value: d.value,
              itemStyle: {
                color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
                  { offset: 0, color: palette[i % palette.length] },
                  { offset: 1, color: palette[i % palette.length] + '88' }
                ])
              }
            })),
            barMaxWidth: 40,
            itemStyle: {
              borderRadius: [4, 4, 0, 0]
            },
            label: {
              show: true,
              position: 'top',
              fontSize: 12,
              fontWeight: 'bold',
              color: '#606266'
            },
            emphasis: {
              itemStyle: { shadowBlur: 10, shadowColor: "rgba(0,0,0,0.15)" }
            }
          }
        ]
      });
    },

    initCategoryChart(data) {
      this.categoryChart = echarts.init(this.$refs.categoryChart);
      const palette = ["#409EFF", "#67C23A", "#E6A23C", "#F56C6C", "#909399", "#00C6FB", "#6554C0", "#FF6F61", "#36B37E", "#FFAB00"];
      this.categoryChart.setOption({
        tooltip: {
          trigger: "item",
          formatter: "{b}: {c} ({d}%)",
          backgroundColor: "rgba(50, 50, 50, 0.9)",
          textStyle: { color: "#fff" }
        },
        legend: {
          orient: "vertical",
          left: "2%",
          top: "middle",
          textStyle: { color: "#606266", fontSize: 12 },
          itemWidth: 12,
          itemHeight: 12,
          itemGap: 10
        },
        color: palette,
        series: [
          {
            name: "类别占比",
            type: "pie",
            radius: ["40%", "65%"],
            center: ["62%", "50%"],
            avoidLabelOverlap: true,
            data: data,
            itemStyle: {
              borderColor: "#fff",
              borderWidth: 2,
              borderRadius: 6
            },
            label: {
              formatter: "{b}\n{d}%",
              fontSize: 11,
              color: "#606266"
            },
            emphasis: {
              label: { show: true, fontSize: 13, fontWeight: "bold" },
              itemStyle: { shadowBlur: 10, shadowOffsetX: 0, shadowColor: "rgba(0,0,0,0.25)" }
            }
          }
        ]
      });
    },

    initYearChart(data) {
      this.yearChart = echarts.init(this.$refs.yearChart);
      const years = data.map(d => d.name + '年');
      const values = data.map(d => d.value);
      const cumulative = [];
      values.reduce((acc, val) => { const s = acc + val; cumulative.push(s); return s; }, 0);
      this.yearChart.setOption({
        tooltip: {
          trigger: "axis",
          backgroundColor: "rgba(50, 50, 50, 0.9)",
          textStyle: { color: "#fff" }
        },
        legend: {
          data: ['新增项目数', '累计项目数'],
          top: '2%',
          textStyle: { color: '#606266', fontSize: 12 }
        },
        grid: { left: "3%", right: "4%", top: "18%", bottom: "10%", containLabel: true },
        xAxis: {
          type: "category",
          data: years,
          boundaryGap: false,
          axisLine: { lineStyle: { color: "#DCDFE6" } },
          axisLabel: { color: "#606266", fontSize: 12 }
        },
        yAxis: {
          type: "value",
          minInterval: 1,
          axisLine: { show: false },
          axisTick: { show: false },
          splitLine: { lineStyle: { color: "#EBEEF5", type: "dashed" } },
          axisLabel: { color: "#909399" }
        },
        series: [
          {
            name: "新增项目数",
            type: "bar",
            data: values,
            barMaxWidth: 24,
            itemStyle: {
              color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
                { offset: 0, color: "rgba(64,158,255,0.85)" },
                { offset: 1, color: "rgba(64,158,255,0.25)" }
              ]),
              borderRadius: [3, 3, 0, 0]
            },
            label: {
              show: true,
              position: 'top',
              fontSize: 11,
              color: '#409EFF',
              fontWeight: 'bold'
            }
          },
          {
            name: "累计项目数",
            type: "line",
            smooth: true,
            symbol: "circle",
            symbolSize: 8,
            data: cumulative,
            lineStyle: { width: 3, color: "#E6A23C" },
            itemStyle: {
              color: "#E6A23C",
              borderColor: "#fff",
              borderWidth: 2
            },
            areaStyle: {
              color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
                { offset: 0, color: "rgba(230,162,60,0.25)" },
                { offset: 1, color: "rgba(230,162,60,0.02)" }
              ])
            }
          }
        ]
      });
    },

    initHotChart(data) {
      const sorted = (data || []).slice().sort((a, b) => a.viewCount - b.viewCount);
      this.hotChart = echarts.init(this.$refs.hotChart);
      const maxVal = Math.max(...sorted.map(d => d.viewCount || d.value || 0), 1);
      this.hotChart.setOption({
        tooltip: {
          trigger: "axis",
          axisPointer: { type: "shadow" },
          backgroundColor: "rgba(50, 50, 50, 0.9)",
          textStyle: { color: "#fff" }
        },
        grid: { left: "3%", right: "12%", top: "6%", bottom: "6%", containLabel: true },
        xAxis: {
          type: "value",
          axisLine: { show: false },
          axisTick: { show: false },
          splitLine: { lineStyle: { color: "#EBEEF5", type: "dashed" } },
          axisLabel: { color: "#909399" }
        },
        yAxis: {
          type: "category",
          data: sorted.map(d => d.projectName || d.name),
          axisLine: { lineStyle: { color: "#DCDFE6" } },
          axisTick: { show: false },
          axisLabel: {
            width: 100,
            overflow: "truncate",
            color: "#606266",
            fontSize: 12
          }
        },
        series: [
          {
            name: "浏览次数",
            type: "bar",
            data: sorted.map((d, i) => {
              const val = d.viewCount || d.value || 0;
              const ratio = val / maxVal;
              return {
                value: val,
                itemStyle: {
                  color: new echarts.graphic.LinearGradient(0, 0, 1, 0, [
                    { offset: 0, color: ratio > 0.7 ? "#F56C6C" : ratio > 0.4 ? "#E6A23C" : "#409EFF" },
                    { offset: 1, color: ratio > 0.7 ? "#ff9a76" : ratio > 0.4 ? "#ffd666" : "#79bbff" }
                  ]),
                  borderRadius: [0, 4, 4, 0]
                }
              };
            }),
            barMaxWidth: 20,
            label: {
              show: true,
              position: "right",
              formatter: "{c}",
              fontSize: 11,
              color: "#606266"
            }
          }
        ]
      });
    }
  }
};
</script>

<style scoped>
.statistics-page {
  padding: 20px;
  background: #f5f7fa;
  min-height: calc(100vh - 84px);
}

/* 概览卡片 */
.overview-row {
  margin-bottom: 24px;
}

.stat-card {
  border-radius: 10px;
  overflow: hidden;
  margin-bottom: 16px;
  border: none;
  transition: transform 0.3s ease, box-shadow 0.3s ease;
}

.stat-card:hover {
  transform: translateY(-4px);
  box-shadow: 0 8px 24px rgba(0, 0, 0, 0.12);
}

.stat-card__inner {
  display: flex;
  align-items: center;
  padding: 20px 24px;
  position: relative;
  overflow: hidden;
}

.stat-card__inner::after {
  content: "";
  position: absolute;
  right: -20px;
  top: -20px;
  width: 100px;
  height: 100px;
  border-radius: 50%;
  opacity: 0.08;
}

.stat-card--primary {
  background: linear-gradient(135deg, #e8f4ff 0%, #f0f7ff 100%);
  border-left: 4px solid #409EFF;
}
.stat-card--primary::after { background: #409EFF; }

.stat-card--success {
  background: linear-gradient(135deg, #e8fce8 0%, #f0fdf0 100%);
  border-left: 4px solid #67C23A;
}
.stat-card--success::after { background: #67C23A; }

.stat-card--warning {
  background: linear-gradient(135deg, #fff4e0 0%, #fff9f0 100%);
  border-left: 4px solid #E6A23C;
}
.stat-card--warning::after { background: #E6A23C; }

.stat-card--info {
  background: linear-gradient(135deg, #f0f1f5 0%, #f7f8fa 100%);
  border-left: 4px solid #909399;
}
.stat-card--info::after { background: #909399; }

.stat-card__icon-wrap {
  width: 56px;
  height: 56px;
  border-radius: 12px;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 26px;
  color: #fff;
  margin-right: 20px;
  flex-shrink: 0;
}

.stat-card--primary .stat-card__icon-wrap { background: #409EFF; box-shadow: 0 4px 12px rgba(64,158,255,0.35); }
.stat-card--success .stat-card__icon-wrap { background: #67C23A; box-shadow: 0 4px 12px rgba(103,194,58,0.35); }
.stat-card--warning .stat-card__icon-wrap { background: #E6A23C; box-shadow: 0 4px 12px rgba(230,162,60,0.35); }
.stat-card--info .stat-card__icon-wrap    { background: #909399; box-shadow: 0 4px 12px rgba(144,147,153,0.35); }

.stat-card__value {
  font-size: 30px;
  font-weight: 700;
  color: #303133;
  line-height: 1.2;
  letter-spacing: -0.5px;
}

.stat-card__label {
  font-size: 14px;
  color: #909399;
  margin-top: 4px;
}

/* 图表区域 */
.chart-row {
  margin-bottom: 20px;
}

.chart-card {
  border-radius: 10px;
  border: none;
  margin-bottom: 16px;
}

.chart-card__header {
  font-size: 15px;
  font-weight: 600;
  color: #303133;
  display: flex;
  align-items: center;
  gap: 8px;
}

.chart-card__header i {
  font-size: 18px;
  color: #409EFF;
}

.chart-container {
  width: 100%;
  height: 380px;
}
</style>
