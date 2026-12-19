<script setup lang="ts">
import { onMounted, ref } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import { Calendar, Plus } from '@element-plus/icons-vue'
import { fetchRecords, getMealPeriodLabel, type FoodRecord } from '@/api/record'
import { formatAmount } from '@/utils/format'

const router = useRouter()

const records = ref<FoodRecord[]>([])
const loading = ref(false)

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

function goToDetail(record: FoodRecord) {
  router.push(`/records/${record.id}`)
}

function goToCreate() {
  router.push('/records/new')
}

function goToQuickCreate() {
  router.push('/records/quick')
}

function goToEdit(record: FoodRecord) {
  router.push(`/records/${record.id}/edit`)
}

onMounted(loadRecords)
</script>

<template>
  <div class="page">
    <div class="page-header">
      <h2 class="page-title">饮食记录</h2>
      <div class="header-actions">
        <el-button :icon="Calendar" @click="goToQuickCreate">快速记录</el-button>
        <el-button type="primary" :icon="Plus" @click="goToCreate">添加记录</el-button>
      </div>
    </div>

    <div class="page-body">
      <el-table
        v-loading="loading"
        :data="records"
        class="record-table"
        row-key="id"
        @row-click="goToDetail"
      >
        <el-table-column prop="date" label="时间" width="220">
          <template #default="{ row }">
            {{ row.date }} {{ getMealPeriodLabel(row.period) }}
          </template>
        </el-table-column>
        <el-table-column prop="foodName" label="名称" min-width="240">
          <template #default="{ row }">
            <span class="record-name">{{ row.foodName }}</span>
          </template>
        </el-table-column>
        <el-table-column prop="amount" label="金额" width="160">
          <template #default="{ row }">¥{{ formatAmount(row.amount) }}</template>
        </el-table-column>
        <el-table-column label="操作" width="120" fixed="right">
          <template #default="{ row }">
            <el-button link type="primary" @click.stop="goToEdit(row)">编辑</el-button>
          </template>
        </el-table-column>

        <template #empty>
          <el-empty description="暂无饮食记录" :image-size="90" />
        </template>
      </el-table>
    </div>
  </div>
</template>

<style scoped>
.page-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.header-actions {
  display: flex;
  align-items: center;
  gap: 12px;
}

.page-body {
  padding: 16px;
}

.record-table {
  width: 100%;
}

.record-table :deep(.el-table__row) {
  cursor: pointer;
}

.record-name {
  color: #409eff;
}
</style>
