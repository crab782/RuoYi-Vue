<script setup lang="ts">
import { onMounted, ref } from 'vue'
import { useRouter } from 'vue-router'
import { ArrowLeft, Edit } from '@element-plus/icons-vue'
import { fetchRecord, getMealPeriodLabel, type FoodRecord } from '@/api/record'
import { formatAmount } from '@/utils/format'

const props = defineProps<{ id: string }>()
const router = useRouter()

const record = ref<FoodRecord | null>(null)
const loading = ref(false)
const errorMessage = ref('')

async function loadRecord() {
  loading.value = true
  errorMessage.value = ''
  try {
    record.value = await fetchRecord(props.id)
  } catch (error) {
    record.value = null
    errorMessage.value = error instanceof Error ? error.message : '加载饮食记录失败'
  } finally {
    loading.value = false
  }
}

function goBack() {
  router.push('/records')
}

function goToEdit() {
  router.push(`/records/${props.id}/edit`)
}

onMounted(loadRecord)
</script>

<template>
  <div class="page">
    <div class="page-header">
      <div class="header-left">
        <el-button :icon="ArrowLeft" text @click="goBack">返回列表</el-button>
        <h2 class="page-title">饮食记录详情</h2>
      </div>
      <el-button v-if="record" type="primary" :icon="Edit" @click="goToEdit">编辑</el-button>
    </div>

    <div v-loading="loading" class="page-body">
      <el-empty v-if="errorMessage" :description="errorMessage">
        <el-button type="primary" @click="goBack">返回列表</el-button>
      </el-empty>

      <el-descriptions v-else-if="record" :column="1" border class="detail-descriptions">
        <el-descriptions-item label="时间">
          {{ record.date }} {{ getMealPeriodLabel(record.period) }}
        </el-descriptions-item>
        <el-descriptions-item label="名称">{{ record.foodName }}</el-descriptions-item>
        <el-descriptions-item label="金额">¥{{ formatAmount(record.amount) }}</el-descriptions-item>
      </el-descriptions>
    </div>
  </div>
</template>

<style scoped>
.page-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.header-left {
  display: flex;
  align-items: center;
  gap: 8px;
}

.page-body {
  padding: 24px;
}

.detail-descriptions {
  max-width: 720px;
}
</style>
