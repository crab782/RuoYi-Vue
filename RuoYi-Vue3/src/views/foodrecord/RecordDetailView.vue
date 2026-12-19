<template>
  <div class="app-container">
    <el-card shadow="never">
      <template #header>
        <div class="card-header">
          <span>饮食记录详情</span>
          <div>
            <el-button :icon="ArrowLeft" @click="goBack">返回列表</el-button>
            <el-button v-if="record" type="primary" :icon="Edit" @click="goToEdit">修改</el-button>
          </div>
        </div>
      </template>

      <div v-loading="loading" class="detail-body">
        <el-empty v-if="errorMessage" :description="errorMessage">
          <el-button type="primary" @click="goBack">返回列表</el-button>
        </el-empty>

        <el-descriptions v-else-if="record" :column="1" border class="detail-descriptions">
          <el-descriptions-item label="日期">{{ record.date }}</el-descriptions-item>
          <el-descriptions-item label="时段">
            <el-tag disable-transitions>{{ getMealPeriodLabel(record.period) }}</el-tag>
          </el-descriptions-item>
          <el-descriptions-item label="名称">{{ record.foodName }}</el-descriptions-item>
          <el-descriptions-item label="金额">¥{{ formatAmount(record.amount) }}</el-descriptions-item>
        </el-descriptions>
      </div>
    </el-card>
  </div>
</template>

<script setup lang="ts">
import { computed, ref, watch } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { ArrowLeft, Edit } from '@element-plus/icons-vue'
import { fetchRecord, getMealPeriodLabel, type FoodRecord } from '@/api/foodrecord/record'
import { formatAmount } from '@/utils/foodrecord/format'

const route = useRoute()
const router = useRouter()
const recordId = computed(() => String(route.params.id ?? ''))

const record = ref<FoodRecord | null>(null)
const loading = ref(false)
const errorMessage = ref('')

async function loadRecord() {
  if (!recordId.value) {
    return
  }
  loading.value = true
  errorMessage.value = ''
  try {
    record.value = await fetchRecord(recordId.value)
  } catch (error) {
    record.value = null
    errorMessage.value = error instanceof Error ? error.message : '加载饮食记录失败'
  } finally {
    loading.value = false
  }
}

function goBack() {
  router.push('/foodrecord/records')
}

function goToEdit() {
  router.push(`/foodrecord/records/${recordId.value}/edit`)
}

watch(recordId, loadRecord, { immediate: true })
</script>

<style scoped>
.card-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.detail-body {
  min-height: 120px;
}

.detail-descriptions {
  max-width: 720px;
}
</style>
