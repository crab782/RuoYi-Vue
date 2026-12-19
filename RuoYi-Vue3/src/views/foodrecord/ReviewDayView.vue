<template>
  <div class="app-container">
    <el-card shadow="never">
      <template #header>
        <div class="card-header">
          <span>饮食回顾 · {{ date }} 详情</span>
          <el-button :icon="ArrowLeft" @click="goBack">返回日历</el-button>
        </div>
      </template>

      <div v-loading="loading" class="day-detail">
        <el-row :gutter="20">
          <el-col
            v-for="period in MEAL_PERIOD_OPTIONS"
            :key="period.value"
            :xs="24"
            :lg="12"
            class="mb20"
          >
            <el-card shadow="never" class="period-card">
              <template #header>
                <div class="period-header">
                  <span class="period-title">{{ period.label }}</span>
                  <span class="period-count">{{ recordsByPeriod[period.value].length }} 条</span>
                </div>
              </template>

              <el-table :data="recordsByPeriod[period.value]" row-key="id" size="small">
                <el-table-column prop="foodName" label="名称" min-width="150" show-overflow-tooltip />
                <el-table-column prop="amount" label="金额" width="95" align="center">
                  <template #default="{ row }">¥{{ formatAmount(row.amount) }}</template>
                </el-table-column>
                <el-table-column label="操作" width="150" align="center">
                  <template #default="{ row }">
                    <el-button link type="primary" icon="View" @click="goToDetail(row)">详情</el-button>
                    <el-button link type="primary" icon="Edit" @click="goToEdit(row)">修改</el-button>
                  </template>
                </el-table-column>

                <template #empty>
                  <el-empty description="暂无饮食记录" :image-size="60" />
                </template>
              </el-table>
            </el-card>
          </el-col>
        </el-row>
      </div>
    </el-card>
  </div>
</template>

<script setup lang="ts">
import { computed, ref, watch } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import { ArrowLeft } from '@element-plus/icons-vue'
import {
  MEAL_PERIOD_OPTIONS,
  fetchRecords,
  type FoodRecord,
  type MealPeriod,
} from '@/api/foodrecord/record'
import { formatAmount } from '@/utils/foodrecord/format'

const route = useRoute()
const router = useRouter()
const date = computed(() => String(route.params.date ?? ''))

const records = ref<FoodRecord[]>([])
const loading = ref(false)

const recordsByPeriod = computed<Record<MealPeriod, FoodRecord[]>>(() => {
  const grouped = {} as Record<MealPeriod, FoodRecord[]>
  MEAL_PERIOD_OPTIONS.forEach((period) => {
    grouped[period.value] = []
  })
  records.value.forEach((record) => {
    if (record.date === date.value && grouped[record.period]) {
      grouped[record.period].push(record)
    }
  })
  return grouped
})

async function loadRecords() {
  loading.value = true
  try {
    records.value = await fetchRecords()
  } catch (error) {
    records.value = []
    ElMessage.error(error instanceof Error ? error.message : '加载当日饮食记录失败')
  } finally {
    loading.value = false
  }
}

function goBack() {
  router.push({
    path: '/foodrecord/review',
    query: date.value ? { month: date.value.slice(0, 7) } : {},
  })
}

function goToDetail(record: FoodRecord) {
  router.push(`/foodrecord/records/${record.id}`)
}

function goToEdit(record: FoodRecord) {
  router.push(`/foodrecord/records/${record.id}/edit`)
}

watch(date, loadRecords, { immediate: true })
</script>

<style scoped>
.card-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.day-detail {
  min-height: 160px;
}

.period-card {
  height: 100%;
}

.period-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.period-title {
  color: #303133;
  font-size: 15px;
  font-weight: 600;
}

.period-count {
  color: #909399;
  font-size: 13px;
}
</style>
