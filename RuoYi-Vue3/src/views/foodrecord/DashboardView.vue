<template>
  <div class="app-container">
    <el-row :gutter="20" class="mb20">
      <el-col :xs="24" :sm="8">
        <el-card shadow="hover">
          <div class="stat-item">
            <div class="stat-label">饮食数量</div>
            <div class="stat-value">{{ foods.length }}</div>
          </div>
        </el-card>
      </el-col>
      <el-col :xs="24" :sm="8">
        <el-card shadow="hover">
          <div class="stat-item">
            <div class="stat-label">记录条数</div>
            <div class="stat-value">{{ records.length }}</div>
          </div>
        </el-card>
      </el-col>
      <el-col :xs="24" :sm="8">
        <el-card shadow="hover">
          <div class="stat-item">
            <div class="stat-label">今日消费（元）</div>
            <div class="stat-value">{{ todayAmount }}</div>
          </div>
        </el-card>
      </el-col>
    </el-row>

    <el-card shadow="never" class="mb20 heatmap-card">
      <template #header>
        <div class="card-header">
          <span>饮食热力图</span>
          <el-select v-model="heatmapMetric" size="small" class="metric-select">
            <el-option
              v-for="item in HEATMAP_OPTIONS"
              :key="item.value"
              :label="item.label"
              :value="item.value"
            />
          </el-select>
        </div>
      </template>

      <div v-loading="loading" class="heatmap-wrap">
        <div class="heatmap-scroll">
          <div class="heatmap-track" :style="{ '--week-count': heatmapWeeks.length }">
            <div class="month-row">
              <span
                v-for="(week, index) in heatmapWeeks"
                :key="index"
                class="month-label"
              >
                {{ week.monthLabel }}
              </span>
            </div>
            <div class="heatmap-body">
              <div class="weekday-column">
                <span v-for="label in WEEKDAY_LABELS" :key="label" class="weekday-label">
                  {{ label }}
                </span>
              </div>
              <div class="weeks">
                <div v-for="(week, weekIndex) in heatmapWeeks" :key="weekIndex" class="week">
                  <div
                    v-for="cell in week.days"
                    :key="cell.date"
                    class="cell"
                    :class="[`level-${cell.level}`, { 'is-future': cell.future }]"
                    :title="cell.title"
                  ></div>
                </div>
              </div>
            </div>
          </div>
        </div>

        <div class="heatmap-footer">
          <span class="heatmap-desc">{{ metricDescription }}</span>
          <div class="heatmap-legend">
            <span>少</span>
            <span class="legend-cell level-0"></span>
            <span class="legend-cell level-1"></span>
            <span class="legend-cell level-2"></span>
            <span class="legend-cell level-3"></span>
            <span class="legend-cell level-4"></span>
            <span>多</span>
          </div>
        </div>
      </div>
    </el-card>

    <el-card shadow="never">
      <template #header>
        <div class="card-header">
          <span>今日饮食记录</span>
          <div>
            <el-button type="primary" plain :icon="Plus" @click="goToCreate">添加记录</el-button>
            <el-button plain :icon="Calendar" @click="goToQuick">快速记录</el-button>
          </div>
        </div>
      </template>

      <el-table v-loading="loading" :data="todayRecords">
        <el-table-column prop="foodName" label="名称" min-width="180" show-overflow-tooltip />
        <el-table-column prop="period" label="时段" width="100" align="center">
          <template #default="{ row }">
            <el-tag disable-transitions>{{ getMealPeriodLabel(row.period) }}</el-tag>
          </template>
        </el-table-column>
        <el-table-column prop="amount" label="金额" width="120" align="center">
          <template #default="{ row }">¥{{ formatAmount(row.amount) }}</template>
        </el-table-column>
        <template #empty>
          <el-empty description="今日暂无饮食记录" :image-size="90" />
        </template>
      </el-table>
    </el-card>
  </div>
</template>

<script setup lang="ts">
import { computed, onMounted, ref } from 'vue'
import { useRouter } from 'vue-router'
import { Plus, Calendar } from '@element-plus/icons-vue'
import { fetchFoods, type Food } from '@/api/foodrecord/food'
import { fetchRecords, getMealPeriodLabel, type FoodRecord } from '@/api/foodrecord/record'
import { formatAmount, formatDateKey } from '@/utils/foodrecord/format'

type HeatmapMetric = 'frequency' | 'carbs' | 'fat' | 'protein' | 'calories' | 'amount'

const HEATMAP_OPTIONS: ReadonlyArray<{
  label: string
  value: HeatmapMetric
  unit: string
}> = [
  { label: '吃饭频率', value: 'frequency', unit: '个时段' },
  { label: '碳水', value: 'carbs', unit: 'g' },
  { label: '脂肪', value: 'fat', unit: 'g' },
  { label: '蛋白质', value: 'protein', unit: 'g' },
  { label: '热量', value: 'calories', unit: 'kcal' },
  { label: '金额', value: 'amount', unit: '元' },
]

const WEEKDAY_LABELS = ['一', '二', '三', '四', '五', '六', '日']
const CELL_COUNT_DAYS = 364

interface HeatmapCell {
  date: string
  value: number
  level: number
  future: boolean
  title: string
}

interface HeatmapWeek {
  monthLabel: string
  days: HeatmapCell[]
}

const router = useRouter()
const foods = ref<Food[]>([])
const records = ref<FoodRecord[]>([])
const loading = ref(false)
const heatmapMetric = ref<HeatmapMetric>('frequency')

const todayKey = formatDateKey(new Date())
const todayRecords = computed(() => records.value.filter((item) => item.date === todayKey))
const todayAmount = computed(() => {
  const total = todayRecords.value.reduce((sum, item) => sum + item.amount, 0)
  return total.toFixed(2)
})

const currentMetricOption = computed(
  () => HEATMAP_OPTIONS.find((item) => item.value === heatmapMetric.value) ?? HEATMAP_OPTIONS[0],
)

const recordsByDate = computed(() => {
  const map = new Map<string, FoodRecord[]>()
  records.value.forEach((record) => {
    if (!record.date) {
      return
    }
    const list = map.get(record.date)
    if (list) {
      list.push(record)
    } else {
      map.set(record.date, [record])
    }
  })
  return map
})

const foodMap = computed(() => new Map(foods.value.map((food) => [food.id, food])))

/** 按选中的指标计算每天的值 */
const dailyValues = computed(() => {
  const values = new Map<string, number>()
  const metric = heatmapMetric.value
  recordsByDate.value.forEach((dayRecords, date) => {
    if (metric === 'frequency') {
      values.set(date, new Set(dayRecords.map((record) => record.period)).size)
    } else if (metric === 'amount') {
      values.set(date, dayRecords.reduce((sum, record) => sum + record.amount, 0))
    } else {
      values.set(
        date,
        dayRecords.reduce((sum, record) => {
          const food = foodMap.value.get(record.foodId)
          return sum + (food ? food[metric] : 0)
        }, 0),
      )
    }
  })
  return values
})

function formatMetricValue(value: number): string {
  if (heatmapMetric.value === 'frequency') {
    return String(Math.round(value))
  }
  if (heatmapMetric.value === 'amount') {
    return value.toFixed(2)
  }
  return value.toFixed(1)
}

function buildCellTitle(date: string, value: number, future: boolean): string {
  if (future) {
    return date
  }
  const option = currentMetricOption.value
  const dayRecords = recordsByDate.value.get(date) ?? []
  if (heatmapMetric.value === 'frequency') {
    if (!dayRecords.length) {
      return `${date}：暂无记录`
    }
    const periods = Array.from(new Set(dayRecords.map((record) => record.period)))
      .map((period) => getMealPeriodLabel(period))
      .join('、')
    return `${date}：${periods}（${value} 个时段）`
  }
  if (!dayRecords.length) {
    return `${date}：${option.label} 0 ${option.unit}`
  }
  return `${date}：${option.label} ${formatMetricValue(value)} ${option.unit}（${dayRecords.length} 条记录）`
}

const heatmapWeeks = computed<HeatmapWeek[]>(() => {
  const today = new Date()
  const values = dailyValues.value

  let scaleMax = heatmapMetric.value === 'frequency' ? 4 : 1
  if (heatmapMetric.value !== 'frequency') {
    values.forEach((value) => {
      if (value > scaleMax) {
        scaleMax = value
      }
    })
  }

  const startDate = new Date(today.getFullYear(), today.getMonth(), today.getDate())
  startDate.setDate(startDate.getDate() - CELL_COUNT_DAYS)
  // 对齐到周一，保证每列是完整的一周
  const offsetToMonday = (startDate.getDay() + 6) % 7
  startDate.setDate(startDate.getDate() - offsetToMonday)

  const endDate = new Date(today.getFullYear(), today.getMonth(), today.getDate())
  const offsetToSunday = (7 - ((endDate.getDay() + 6) % 7)) % 7
  endDate.setDate(endDate.getDate() + offsetToSunday)

  const weeks: HeatmapWeek[] = []
  const cursor = new Date(startDate)
  let previousMonth = -1

  while (cursor <= endDate) {
    const weekStart = new Date(cursor)
    const monthLabel = weekStart.getMonth() !== previousMonth ? `${weekStart.getMonth() + 1}月` : ''
    previousMonth = weekStart.getMonth()
    const days: HeatmapCell[] = []

    for (let i = 0; i < 7; i++) {
      const date = new Date(cursor)
      const key = formatDateKey(date)
      const future = key > todayKey
      const value = future ? 0 : values.get(key) ?? 0
      const level =
        future || value <= 0
          ? 0
          : Math.max(1, Math.min(4, Math.ceil((value / scaleMax) * 4)))
      days.push({
        date: key,
        value,
        level,
        future,
        title: buildCellTitle(key, value, future),
      })
      cursor.setDate(cursor.getDate() + 1)
    }

    weeks.push({ monthLabel, days })
  }

  return weeks
})

const metricDescription = computed(() => {
  if (heatmapMetric.value === 'frequency') {
    return '吃饭频率：当天 4 个时段中只要有记录，就计为 1 个时段（同一天同一时段重复记录只算 1 次）'
  }
  if (heatmapMetric.value === 'amount') {
    return `金额：汇总当天全部饮食记录的金额，单位元`
  }
  return `${currentMetricOption.value.label}：汇总当天全部饮食记录对应饮食的${currentMetricOption.value.label}，单位 ${currentMetricOption.value.unit}`
})

async function loadData() {
  loading.value = true
  try {
    const [foodList, recordList] = await Promise.all([fetchFoods(), fetchRecords()])
    foods.value = foodList
    records.value = recordList
  } finally {
    loading.value = false
  }
}

function goToCreate() {
  router.push('/foodrecord/records/new')
}

function goToQuick() {
  router.push('/foodrecord/records/quick')
}

onMounted(loadData)
</script>

<style scoped>
.stat-item {
  text-align: center;
}

.stat-label {
  color: #909399;
  font-size: 14px;
}

.stat-value {
  margin-top: 10px;
  color: #303133;
  font-size: 28px;
  font-weight: 600;
}

.card-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.metric-select {
  width: 140px;
}

.heatmap-wrap {
  min-height: 150px;
}

.heatmap-scroll {
  overflow-x: auto;
  padding-bottom: 8px;
}

.heatmap-track {
  display: inline-block;
  min-width: max-content;
}

.month-row {
  display: grid;
  grid-template-columns: repeat(var(--week-count), 13px);
  column-gap: 3px;
  margin-left: 26px;
  margin-bottom: 4px;
  height: 16px;
}

.month-label {
  color: #606266;
  font-size: 11px;
  line-height: 16px;
  white-space: nowrap;
}

.heatmap-body {
  display: flex;
  align-items: flex-start;
}

.weekday-column {
  display: flex;
  flex-direction: column;
  width: 26px;
  gap: 3px;
}

.weekday-label {
  height: 13px;
  color: #909399;
  font-size: 10px;
  line-height: 13px;
}

.weeks {
  display: flex;
  gap: 3px;
}

.week {
  display: flex;
  flex-direction: column;
  gap: 3px;
}

.cell,
.legend-cell {
  width: 13px;
  height: 13px;
  border-radius: 2px;
  background-color: #ebedf0;
}

.cell.level-0,
.legend-cell.level-0 {
  background-color: #ebedf0;
}

.cell.level-1,
.legend-cell.level-1 {
  background-color: #9be9a8;
}

.cell.level-2,
.legend-cell.level-2 {
  background-color: #40c463;
}

.cell.level-3,
.legend-cell.level-3 {
  background-color: #30a14e;
}

.cell.level-4,
.legend-cell.level-4 {
  background-color: #216e39;
}

.cell.is-future {
  background-color: transparent;
}

.cell:not(.is-future):hover {
  outline: 1px solid #409eff;
  outline-offset: 1px;
}

.heatmap-footer {
  display: flex;
  align-items: center;
  justify-content: space-between;
  flex-wrap: wrap;
  gap: 10px;
  margin-top: 10px;
}

.heatmap-desc {
  color: #909399;
  font-size: 12px;
}

.heatmap-legend {
  display: flex;
  align-items: center;
  gap: 4px;
  color: #909399;
  font-size: 12px;
  white-space: nowrap;
}
</style>
