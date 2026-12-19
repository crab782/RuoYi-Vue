<template>
  <div class="app-container">
    <el-card shadow="never">
      <template #header>
        <div class="card-header">
          <span>饮食回顾 · {{ date }} 详情</span>
          <el-button :icon="ArrowLeft" @click="goBack">返回日历</el-button>
        </div>
      </template>

      <el-table v-loading="loading" :data="dayRecords" row-key="id">
        <el-table-column prop="period" label="时段" width="110" align="center">
          <template #default="{ row }">
            <el-tag disable-transitions>{{ getMealPeriodLabel(row.period) }}</el-tag>
          </template>
        </el-table-column>
        <el-table-column prop="foodName" label="名称" min-width="200" show-overflow-tooltip />
        <el-table-column prop="amount" label="金额" width="130" align="center">
          <template #default="{ row }">¥{{ formatAmount(row.amount) }}</template>
        </el-table-column>
        <el-table-column label="操作" width="160" align="center">
          <template #default="{ row }">
            <el-button link type="primary" icon="View" @click="goToDetail(row)">详情</el-button>
            <el-button link type="primary" icon="Edit" @click="goToEdit(row)">修改</el-button>
          </template>
        </el-table-column>

        <template #empty>
          <el-empty description="当日暂无饮食记录" :image-size="90" />
        </template>
      </el-table>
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
  getMealPeriodLabel,
  type FoodRecord,
} from '@/api/foodrecord/record'
import { formatAmount } from '@/utils/foodrecord/format'

const route = useRoute()
const router = useRouter()
const date = computed(() => String(route.params.date ?? ''))

const records = ref<FoodRecord[]>([])
const loading = ref(false)

/** 当日记录按早餐、午餐、晚餐、夜宵顺序排列 */
const dayRecords = computed<FoodRecord[]>(() => {
  const result: FoodRecord[] = []
  MEAL_PERIOD_OPTIONS.forEach((period) => {
    records.value.forEach((record) => {
      if (record.date === date.value && record.period === period.value) {
        result.push(record)
      }
    })
  })
  return result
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
</style>
