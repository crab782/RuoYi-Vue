<template>
  <div class="app-container review-page">
    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button type="primary" plain icon="Refresh" :loading="loading" @click="loadRecords">刷新</el-button>
      </el-col>
    </el-row>

    <el-card shadow="never" v-loading="loading">
      <el-calendar v-model="currentDate">
        <template #date-cell="{ data }">
          <div class="calendar-cell" :class="{ 'is-other-month': data.type !== 'current-month' }">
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
import { ElMessage } from 'element-plus'
import { fetchRecords, type FoodRecord } from '@/api/foodrecord/record'

const currentDate = ref(new Date())
const records = ref<FoodRecord[]>([])
const loading = ref(false)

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
.review-page :deep(.el-calendar__body) {
  padding: 12px 0 0;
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
