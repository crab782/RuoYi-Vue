<template>
  <div class="app-container">
    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button type="primary" plain icon="Plus" @click="goToCreate">添加记录</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="success" plain icon="Calendar" @click="goToQuickCreate">快速记录</el-button>
      </el-col>
      <right-toolbar :search="false" @queryTable="loadRecords" />
    </el-row>

    <el-table v-loading="loading" :data="records" row-key="id">
      <el-table-column prop="date" label="日期" width="130" align="center" />
      <el-table-column prop="period" label="时段" width="100" align="center">
        <template #default="{ row }">
          <el-tag disable-transitions>{{ getMealPeriodLabel(row.period) }}</el-tag>
        </template>
      </el-table-column>
      <el-table-column prop="foodName" label="名称" min-width="200" show-overflow-tooltip />
      <el-table-column prop="amount" label="金额" width="130" align="center">
        <template #default="{ row }">¥{{ formatAmount(row.amount) }}</template>
      </el-table-column>
      <el-table-column label="操作" width="160" align="center" class-name="small-padding fixed-width">
        <template #default="{ row }">
          <el-button link type="primary" icon="View" @click="goToDetail(row)">详情</el-button>
          <el-button link type="primary" icon="Edit" @click="goToEdit(row)">修改</el-button>
        </template>
      </el-table-column>

      <template #empty>
        <el-empty description="暂无饮食记录" :image-size="90" />
      </template>
    </el-table>
  </div>
</template>

<script setup lang="ts">
import { onMounted, ref } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import { fetchRecords, getMealPeriodLabel, type FoodRecord } from '@/api/foodrecord/record'
import { formatAmount } from '@/utils/foodrecord/format'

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
  router.push(`/foodrecord/records/${record.id}`)
}

function goToCreate() {
  router.push('/foodrecord/records/new')
}

function goToQuickCreate() {
  router.push('/foodrecord/records/quick')
}

function goToEdit(record: FoodRecord) {
  router.push(`/foodrecord/records/${record.id}/edit`)
}

onMounted(loadRecords)
</script>
