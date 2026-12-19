<script setup lang="ts">
import { onMounted, ref } from 'vue'
import { useRouter } from 'vue-router'
import { ArrowLeft, Edit } from '@element-plus/icons-vue'
import { fetchFood, getFoodTypeLabel, getFoodTypeTagType, type Food } from '@/api/food'

const props = defineProps<{ id: string }>()
const router = useRouter()

const food = ref<Food | null>(null)
const loading = ref(false)
const errorMessage = ref('')

async function loadFood() {
  loading.value = true
  errorMessage.value = ''
  try {
    food.value = await fetchFood(props.id)
  } catch (error) {
    food.value = null
    errorMessage.value = error instanceof Error ? error.message : '加载饮食详情失败'
  } finally {
    loading.value = false
  }
}

function goBack() {
  router.push('/foods')
}

function goToEdit() {
  router.push(`/foods/${props.id}/edit`)
}

onMounted(loadFood)
</script>

<template>
  <div class="page">
    <div class="page-header">
      <div class="header-left">
        <el-button :icon="ArrowLeft" text @click="goBack">返回列表</el-button>
        <h2 class="page-title">饮食详情</h2>
      </div>
      <el-button v-if="food" type="primary" :icon="Edit" @click="goToEdit">编辑</el-button>
    </div>

    <div v-loading="loading" class="page-body">
      <el-empty v-if="errorMessage" :description="errorMessage">
        <el-button type="primary" @click="goBack">返回列表</el-button>
      </el-empty>

      <el-descriptions v-else-if="food" :column="1" border class="detail-descriptions">
        <el-descriptions-item label="名称">{{ food.name }}</el-descriptions-item>
        <el-descriptions-item label="类型">
          <el-tag :type="getFoodTypeTagType(food.type)" disable-transitions>
            {{ getFoodTypeLabel(food.type) }}
          </el-tag>
        </el-descriptions-item>
        <el-descriptions-item label="价格">¥{{ food.price.toFixed(2) }}</el-descriptions-item>
        <el-descriptions-item label="碳水">{{ food.carbs.toFixed(1) }} g</el-descriptions-item>
        <el-descriptions-item label="脂肪">{{ food.fat.toFixed(1) }} g</el-descriptions-item>
        <el-descriptions-item label="蛋白质">{{ food.protein.toFixed(1) }} g</el-descriptions-item>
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
