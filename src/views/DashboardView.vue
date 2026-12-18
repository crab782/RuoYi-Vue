<script setup lang="ts">
import { computed, nextTick, onBeforeUnmount, onMounted, ref } from 'vue'
import { ElMessage } from 'element-plus'
import { use, init, type EChartsType } from 'echarts/core'
import { LineChart } from 'echarts/charts'
import { GridComponent, TooltipComponent } from 'echarts/components'
import { CanvasRenderer } from 'echarts/renderers'
import type { EChartsOption } from 'echarts'
import { fetchDailyCalories, type DailyCalories } from '@/api/stats'
import { formatDateKey } from '@/utils/format'

use([LineChart, GridComponent, TooltipComponent, CanvasRenderer])

const chartRef = ref<HTMLDivElement>()
const dateRange = ref<[string, string]>(getDefaultRange())
const loading = ref(false)
const data = ref<DailyCalories[]>([])

let chart: EChartsType | null = null
let resizeObserver: ResizeObserver | null = null

function getDefaultRange(): [string, string] {
  const end = new Date()
  const start = new Date()
  start.setDate(end.getDate() - 13)
  return [formatDateKey(start), formatDateKey(end)]
}

function renderChart() {
  if (!chartRef.value) {
    return
  }

  if (!chart) {
    chart = init(chartRef.value)
    resizeObserver = new ResizeObserver(() => {
      chart?.resize()
    })
    resizeObserver.observe(chartRef.value)
  }

  const option: EChartsOption = {
    grid: {
      left: 16,
      right: 24,
      top: 36,
      bottom: 8,
      containLabel: true,
    },
    tooltip: {
      trigger: 'axis',
      formatter: '{b}<br/>摄入热量：{c} 千卡',
    },
    xAxis: {
      type: 'category',
      boundaryGap: false,
      data: data.value.map((item) => item.date),
      axisLine: {
        lineStyle: {
          color: '#dcdfe6',
        },
      },
      axisTick: {
        show: false,
      },
      axisLabel: {
        color: '#909399',
        hideOverlap: true,
        formatter: (value: string) => value.slice(5),
      },
    },
    yAxis: {
      type: 'value',
      name: '千卡',
      nameTextStyle: {
        color: '#909399',
      },
      axisLabel: {
        color: '#909399',
      },
      splitLine: {
        lineStyle: {
          type: 'dashed',
          color: '#ebeef5',
        },
      },
    },
    series: [
      {
        name: '摄入热量',
        type: 'line',
        smooth: true,
        showSymbol: false,
        symbol: 'circle',
        symbolSize: 6,
        lineStyle: {
          width: 2,
          color: '#409eff',
        },
        itemStyle: {
          color: '#409eff',
        },
        areaStyle: {
          color: {
            type: 'linear',
            x: 0,
            y: 0,
            x2: 0,
            y2: 1,
            colorStops: [
              { offset: 0, color: 'rgba(64, 158, 255, 0.28)' },
              { offset: 1, color: 'rgba(64, 158, 255, 0.02)' },
            ],
          },
        },
        data: data.value.map((item) => item.calories),
      },
    ],
  }

  chart.setOption(option, true)
}

async function loadCalories() {
  if (!dateRange.value) {
    return
  }

  loading.value = true
  try {
    const [start, end] = dateRange.value
    data.value = await fetchDailyCalories(start, end)
    await nextTick()
    renderChart()
  } catch (error) {
    ElMessage.error(error instanceof Error ? error.message : '加载热量数据失败')
  } finally {
    loading.value = false
  }
}

const shortcuts = [
  {
    text: '最近 7 天',
    value: () => {
      const end = new Date()
      const start = new Date()
      start.setDate(end.getDate() - 6)
      return [start, end]
    },
  },
  {
    text: '最近 30 天',
    value: () => {
      const end = new Date()
      const start = new Date()
      start.setDate(end.getDate() - 29)
      return [start, end]
    },
  },
  {
    text: '本月',
    value: () => {
      const end = new Date()
      const start = new Date(end.getFullYear(), end.getMonth(), 1)
      return [start, end]
    },
  },
]

const totalCalories = computed(() =>
  data.value.reduce((sum, item) => sum + item.calories, 0),
)
const averageCalories = computed(() =>
  data.value.length > 0 ? Math.round(totalCalories.value / data.value.length) : 0,
)

async function handleRangeChange() {
  await loadCalories()
}

onMounted(handleRangeChange)

onBeforeUnmount(() => {
  resizeObserver?.disconnect()
  resizeObserver = null
  chart?.dispose()
  chart = null
})
</script>

<template>
  <div class="page">
    <div class="page-header">
      <h2 class="page-title">仪表盘</h2>
      <el-date-picker
        v-model="dateRange"
        type="daterange"
        value-format="YYYY-MM-DD"
        range-separator="至"
        start-placeholder="开始日期"
        end-placeholder="结束日期"
        :shortcuts="shortcuts"
        :clearable="false"
        @change="handleRangeChange"
      />
    </div>

    <div class="page-body dashboard-body">
      <div class="stat-row">
        <div class="stat-card">
          <span class="stat-label">累计摄入</span>
          <span class="stat-value">{{ totalCalories.toLocaleString() }} <small>千卡</small></span>
        </div>
        <div class="stat-card">
          <span class="stat-label">日均摄入</span>
          <span class="stat-value">{{ averageCalories.toLocaleString() }} <small>千卡</small></span>
        </div>
        <div class="stat-card">
          <span class="stat-label">统计天数</span>
          <span class="stat-value">{{ data.length }} <small>天</small></span>
        </div>
      </div>

      <div v-loading="loading" class="chart-card">
        <div class="chart-header">
          <h3>每日摄入热量趋势</h3>
          <span class="chart-unit">单位：千卡</span>
        </div>
        <div ref="chartRef" class="chart"></div>
      </div>
    </div>
  </div>
</template>

<style scoped>
.page-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 16px;
}

.dashboard-body {
  padding: 20px;
}

.stat-row {
  display: grid;
  grid-template-columns: repeat(3, minmax(0, 1fr));
  gap: 16px;
  margin-bottom: 16px;
}

.stat-card {
  display: flex;
  flex-direction: column;
  gap: 6px;
  padding: 18px 20px;
  background-color: #f5f7fa;
  border: 1px solid #ebeef5;
  border-radius: 6px;
}

.stat-label {
  color: #909399;
  font-size: 13px;
}

.stat-value {
  color: #303133;
  font-size: 24px;
  font-weight: 600;
  line-height: 1.2;
}

.stat-value small {
  color: #909399;
  font-size: 12px;
  font-weight: normal;
}

.chart-card {
  padding: 20px;
  background-color: #ffffff;
  border: 1px solid #ebeef5;
  border-radius: 6px;
}

.chart-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 8px;
}

.chart-header h3 {
  color: #303133;
  font-size: 16px;
  font-weight: 600;
}

.chart-unit {
  color: #909399;
  font-size: 12px;
}

.chart {
  width: 100%;
  height: 420px;
}
</style>
