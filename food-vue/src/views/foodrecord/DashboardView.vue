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

const router = useRouter()
const foods = ref<Food[]>([])
const records = ref<FoodRecord[]>([])
const loading = ref(false)

const todayKey = formatDateKey(new Date())
const todayRecords = computed(() => records.value.filter((item) => item.date === todayKey))
const todayAmount = computed(() => {
  const total = todayRecords.value.reduce((sum, item) => sum + item.amount, 0)
  return total.toFixed(2)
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
</style>
