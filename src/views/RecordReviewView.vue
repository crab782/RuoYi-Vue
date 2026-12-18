<script setup lang="ts">
import { computed, onMounted, ref } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import { ArrowLeft, ArrowRight } from '@element-plus/icons-vue'
import { fetchRecords, getMealPeriodLabel, type FoodRecord, type MealPeriod } from '@/api/record'
import { formatDateKey } from '@/utils/format'

const WEEKDAY_LABELS = ['周一', '周二', '周三', '周四', '周五', '周六', '周日']
const MAX_VISIBLE_RECORDS = 3
const MEAL_PERIOD_SHORT: Record<MealPeriod, string> = {
  breakfast: '早',
  lunch: '午',
  dinner: '晚',
  lateNight: '夜',
}

const router = useRouter()

const records = ref<FoodRecord[]>([])
const loading = ref(false)
const currentMonth = ref(new Date(new Date().getFullYear(), new Date().getMonth(), 1))

const todayKey = formatDateKey(new Date())

const recordsByDate = computed(() => {
  const map = new Map<string, FoodRecord[]>()
  for (const record of records.value) {
    const list = map.get(record.date) ?? []
    list.push(record)
    map.set(record.date, list)
  }
  return map
})

const calendarDays = computed(() => {
  const year = currentMonth.value.getFullYear()
  const month = currentMonth.value.getMonth()
  const firstDay = new Date(year, month, 1)
  // 周一作为一周的第一天
  const startOffset = (firstDay.getDay() + 6) % 7
  const daysInMonth = new Date(year, month + 1, 0).getDate()
  const totalCells = Math.ceil((startOffset + daysInMonth) / 7) * 7
  const gridStart = new Date(year, month, 1 - startOffset)

  return Array.from({ length: totalCells }, (_, index) => {
    const date = new Date(gridStart)
    date.setDate(gridStart.getDate() + index)
    const dateKey = formatDateKey(date)

    return {
      dateKey,
      day: date.getDate(),
      inMonth: date.getMonth() === month,
      isToday: dateKey === todayKey,
      records: recordsByDate.value.get(dateKey) ?? [],
    }
  })
})

const monthLabel = computed(
  () => `${currentMonth.value.getFullYear()}年${currentMonth.value.getMonth() + 1}月`,
)

async function loadRecords() {
  loading.value = true
  try {
    records.value = await fetchRecords()
  } catch (error) {
    ElMessage.error(error instanceof Error ? error.message : '加载饮食记录失败')
  } finally {
    loading.value = false
  }
}

function changeMonth(offset: number) {
  currentMonth.value = new Date(
    currentMonth.value.getFullYear(),
    currentMonth.value.getMonth() + offset,
    1,
  )
}

function goToToday() {
  const now = new Date()
  currentMonth.value = new Date(now.getFullYear(), now.getMonth(), 1)
}

function goToRecord(record: FoodRecord) {
  router.push(`/records/${record.id}`)
}

onMounted(loadRecords)
</script>

<template>
  <div class="page">
    <div class="page-header">
      <h2 class="page-title">快速回顾</h2>

      <div class="month-actions">
        <el-button :icon="ArrowLeft" circle @click="changeMonth(-1)" />
        <el-date-picker
          v-model="currentMonth"
          type="month"
          format="YYYY年MM月"
          :clearable="false"
          class="month-picker"
        />
        <el-button :icon="ArrowRight" circle @click="changeMonth(1)" />
        <el-button @click="goToToday">今天</el-button>
      </div>
    </div>

    <div v-loading="loading" class="page-body review-body">
      <div class="calendar">
        <div class="weekday-row">
          <div v-for="label in WEEKDAY_LABELS" :key="label" class="weekday">{{ label }}</div>
        </div>

        <div class="day-grid">
          <div
            v-for="day in calendarDays"
            :key="day.dateKey"
            class="day-cell"
            :class="{
              'out-of-month': !day.inMonth,
              'is-today': day.isToday,
            }"
          >
            <div class="day-head">
              <span class="day-number">{{ day.day }}</span>
              <span v-if="day.records.length > 0" class="day-count">
                {{ day.records.length }} 条
              </span>
            </div>

            <div class="meal-list">
              <div
                v-for="record in day.records.slice(0, MAX_VISIBLE_RECORDS)"
                :key="record.id"
                class="meal-item"
                :title="`${getMealPeriodLabel(record.period)} · ${record.foodName}`"
                @click="goToRecord(record)"
              >
                <span class="meal-badge" :class="`period-${record.period}`">
                  {{ MEAL_PERIOD_SHORT[record.period] }}
                </span>
                <span class="meal-name">{{ record.foodName }}</span>
              </div>

              <div v-if="day.records.length > MAX_VISIBLE_RECORDS" class="more-records">
                还有 {{ day.records.length - MAX_VISIBLE_RECORDS }} 条
              </div>
            </div>
          </div>
        </div>
      </div>

      <p class="review-tip">当前月份：{{ monthLabel }}，点击饮食名称可查看记录详情。</p>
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

.month-actions {
  display: flex;
  align-items: center;
  gap: 8px;
}

.month-picker {
  width: 150px;
}

.review-body {
  padding: 20px;
}

.calendar {
  min-width: 840px;
}

.weekday-row {
  display: grid;
  grid-template-columns: repeat(7, minmax(0, 1fr));
  gap: 1px;
  overflow: hidden;
  background-color: #ebeef5;
  border: 1px solid #ebeef5;
  border-bottom: none;
  border-radius: 6px 6px 0 0;
}

.weekday {
  padding: 10px 12px;
  color: #606266;
  font-size: 13px;
  font-weight: 500;
  text-align: center;
  background-color: #f5f7fa;
}

.day-grid {
  display: grid;
  grid-template-columns: repeat(7, minmax(0, 1fr));
  gap: 1px;
  overflow: hidden;
  background-color: #ebeef5;
  border: 1px solid #ebeef5;
  border-radius: 0 0 6px 6px;
}

.day-cell {
  display: flex;
  flex-direction: column;
  min-height: 130px;
  padding: 8px;
  background-color: #ffffff;
}

.day-cell.out-of-month {
  background-color: #fafafa;
}

.day-cell.out-of-month .day-number,
.day-cell.out-of-month .meal-item {
  opacity: 0.45;
}

.day-head {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 6px;
}

.day-number {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  width: 24px;
  height: 24px;
  color: #303133;
  font-size: 13px;
  font-weight: 600;
  border-radius: 50%;
}

.day-cell.is-today .day-number {
  color: #ffffff;
  background-color: #409eff;
}

.day-count {
  color: #909399;
  font-size: 12px;
}

.meal-list {
  display: flex;
  flex: 1;
  flex-direction: column;
  gap: 4px;
  min-height: 0;
}

.meal-item {
  display: flex;
  align-items: center;
  gap: 4px;
  min-width: 0;
  padding: 2px 4px;
  border-radius: 3px;
  cursor: pointer;
}

.meal-item:hover {
  background-color: #f5f7fa;
}

.meal-badge {
  flex-shrink: 0;
  width: 16px;
  height: 16px;
  color: #ffffff;
  font-size: 10px;
  line-height: 16px;
  text-align: center;
  border-radius: 3px;
}

.period-breakfast {
  background-color: #e6a23c;
}

.period-lunch {
  background-color: #409eff;
}

.period-dinner {
  background-color: #7d6fdc;
}

.period-lateNight {
  background-color: #909399;
}

.meal-name {
  overflow: hidden;
  color: #606266;
  font-size: 12px;
  white-space: nowrap;
  text-overflow: ellipsis;
}

.more-records {
  padding-left: 24px;
  color: #909399;
  font-size: 12px;
}

.review-tip {
  margin-top: 12px;
  color: #909399;
  font-size: 12px;
}
</style>
