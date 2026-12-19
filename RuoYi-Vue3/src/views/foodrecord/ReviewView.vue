<template>
  <div class="app-container review-page">
    <el-card shadow="never" v-loading="loading">
      <template #header>
        <div class="review-header">
          <span class="review-title">{{ monthTitle }}</span>
          <div class="month-controls">
            <el-button size="small" :icon="ArrowLeft" @click="changeMonth(-1)">后退</el-button>
            <el-button-group class="month-buttons">
              <el-button
                v-for="month in recentMonths"
                :key="month.key"
                size="small"
                :type="month.key === selectedMonthKey ? 'primary' : 'default'"
                @click="selectMonth(month.date)"
              >
                {{ month.label }}
              </el-button>
            </el-button-group>
            <el-button size="small" :icon="ArrowRight" :disabled="!canGoNext" @click="changeMonth(1)">
              前进
            </el-button>
            <el-date-picker
              v-model="currentDate"
              type="month"
              size="small"
              placeholder="选择月份"
              format="YYYY年MM月"
              :clearable="false"
              :disabled-date="disableFutureMonth"
              class="month-picker"
            />
          </div>
        </div>
      </template>

      <el-calendar v-model="currentDate">
        <template #date-cell="{ data }">
          <div
            class="calendar-cell"
            :class="{ 'is-other-month': data.type !== 'current-month' }"
            :title="`查看 ${data.day} 的饮食详情`"
            @click="goToDayDetail(data.day)"
          >
            <div class="calendar-day">{{ getDayNumber(data.day) }}</div>
            <div v-if="recordsByDate[data.day]?.length" class="record-list">
              <div
                v-for="(name, index) in recordsByDate[data.day]"
                :key="`${data.day}-${index}`"
                class="record-name"
                :title="name"
              >
                {{ name }}
              </div>
            </div>
          </div>
        </template>
      </el-calendar>
    </el-card>
  </div>
</template>

<script setup lang="ts">
import { computed, onMounted, ref } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import { ArrowLeft, ArrowRight } from '@element-plus/icons-vue'
import { fetchRecords, type FoodRecord } from '@/api/foodrecord/record'

const route = useRoute()
const router = useRouter()
const records = ref<FoodRecord[]>([])
const loading = ref(false)

function formatMonthKey(date: Date): string {
  return `${date.getFullYear()}-${String(date.getMonth() + 1).padStart(2, '0')}`
}

const today = new Date()
const currentMonthKey = formatMonthKey(today)

function resolveInitialMonth(): Date {
  const month = route.query.month
  if (typeof month === 'string' && /^\d{4}-\d{2}$/.test(month) && month <= currentMonthKey) {
    const [year, monthNumber] = month.split('-').map(Number)
    return new Date(year, monthNumber - 1, 1)
  }
  return new Date()
}

const currentDate = ref(resolveInitialMonth())
const selectedMonthKey = computed(() => formatMonthKey(currentDate.value))
const canGoNext = computed(() => selectedMonthKey.value < currentMonthKey)

/** 动态生成最近 6 个月（只包含当前月及过去月份，不显示未来月份） */
const recentMonths = Array.from({ length: 6 }, (_, index) => {
  const date = new Date(today.getFullYear(), today.getMonth() - (5 - index), 1)
  return {
    key: formatMonthKey(date),
    label: `${date.getMonth() + 1}月`,
    date,
  }
})

const monthTitle = computed(
  () => `${currentDate.value.getFullYear()}年${currentDate.value.getMonth() + 1}月`,
)

function changeMonth(offset: number) {
  const next = new Date(currentDate.value.getFullYear(), currentDate.value.getMonth() + offset, 1)
  if (offset > 0 && formatMonthKey(next) > currentMonthKey) {
    return
  }
  currentDate.value = next
}

function selectMonth(date: Date) {
  currentDate.value = new Date(date)
}

function disableFutureMonth(date: Date): boolean {
  return (
    date.getFullYear() > today.getFullYear() ||
    (date.getFullYear() === today.getFullYear() && date.getMonth() > today.getMonth())
  )
}

/** 按日期归类饮食记录名称 */
const recordsByDate = computed<Record<string, string[]>>(() => {
  const grouped: Record<string, string[]> = {}
  records.value.forEach((record) => {
    if (!record.date) {
      return
    }
    if (!grouped[record.date]) {
      grouped[record.date] = []
    }
    grouped[record.date].push(record.foodName || '未命名饮食')
  })
  return grouped
})

function getDayNumber(day: string): number {
  return Number(day.slice(8, 10))
}

function goToDayDetail(day: string) {
  router.push({
    path: `/foodrecord/review/${day}`,
    query: { month: day.slice(0, 7) },
  })
}

async function loadRecords() {
  loading.value = true
  try {
    records.value = await fetchRecords()
  } catch (error) {
    ElMessage.error(error instanceof Error ? error.message : '加载饮食回顾失败')
  } finally {
    loading.value = false
  }
}

onMounted(loadRecords)
</script>

<style scoped>
.review-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  flex-wrap: wrap;
  gap: 10px;
}

.review-title {
  color: #303133;
  font-size: 16px;
  font-weight: 600;
}

.month-controls {
  display: flex;
  align-items: center;
  flex-wrap: wrap;
  gap: 10px;
}

.month-picker {
  width: 150px;
}

.review-page :deep(.el-calendar__header) {
  display: none;
}

.review-page :deep(.el-calendar__body) {
  padding: 0;
}

.review-page :deep(.el-calendar-table thead) {
  display: none;
}

.review-page :deep(.el-calendar-table .el-calendar-day) {
  height: auto;
  min-height: 96px;
  padding: 6px 8px;
}

.review-page :deep(.el-calendar-table td.is-selected) {
  background-color: #ecf5ff;
}

.calendar-cell {
  display: flex;
  flex-direction: column;
  gap: 4px;
  min-height: 82px;
  cursor: pointer;
}

.calendar-cell:hover .calendar-day {
  color: #409eff;
}

.calendar-day {
  color: #303133;
  font-size: 13px;
  font-weight: 600;
  line-height: 20px;
}

.is-other-month {
  opacity: 0.45;
}

.record-list {
  display: flex;
  flex-direction: column;
  gap: 2px;
}

.record-name {
  padding: 0 6px;
  overflow: hidden;
  color: #409eff;
  font-size: 12px;
  line-height: 20px;
  text-overflow: ellipsis;
  white-space: nowrap;
  background-color: #ecf5ff;
  border-radius: 3px;
}
</style>
