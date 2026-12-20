<template>
  <div class="app-container">
    <el-card shadow="never">
      <template #header>
        <div class="card-header">
          <span>饮食详情</span>
          <div>
            <el-button :icon="ArrowLeft" @click="goBack">返回列表</el-button>
            <el-button v-if="food" type="primary" :icon="Edit" @click="goToEdit">修改</el-button>
          </div>
        </div>
      </template>

      <div v-loading="loading" class="detail-body">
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
          <el-descriptions-item label="热量">{{ food.calories.toFixed(1) }} kcal</el-descriptions-item>
          <el-descriptions-item v-for="field in displayFields" :key="field.id" :label="field.fieldName">
            {{ getFieldValue(field) }}
          </el-descriptions-item>
        </el-descriptions>
      </div>
    </el-card>
  </div>
</template>

<script setup lang="ts">
import { computed, ref, watch } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { ArrowLeft, Edit } from '@element-plus/icons-vue'
import { fetchFood, getFoodTypeLabel, getFoodTypeTagType, type Food } from '@/api/foodrecord/food'
import { fetchFoodFields, type FoodField } from '@/api/foodrecord/field'

const route = useRoute()
const router = useRouter()
const foodId = computed(() => String(route.params.id ?? ''))

const food = ref<Food | null>(null)
const fields = ref<FoodField[]>([])
const loading = ref(false)
const errorMessage = ref('')

const displayFields = computed(() =>
  fields.value.filter((field) => {
    if (field.status === '0') {
      return true
    }
    const value = food.value?.customFields?.[field.fieldKey]
    return value !== undefined && value !== null && value !== ''
  }),
)

function getFieldValue(field: FoodField): string {
  const value = food.value?.customFields?.[field.fieldKey]
  if (value === undefined || value === null || value === '') {
    return '-'
  }
  return String(value)
}

async function loadFood() {
  if (!foodId.value) {
    return
  }
  loading.value = true
  errorMessage.value = ''
  try {
    const [foodData, fieldList] = await Promise.all([
      fetchFood(foodId.value),
      fetchFoodFields().catch(() => [] as FoodField[]),
    ])
    food.value = foodData
    fields.value = fieldList
  } catch (error) {
    food.value = null
    errorMessage.value = error instanceof Error ? error.message : '加载饮食详情失败'
  } finally {
    loading.value = false
  }
}

function goBack() {
  router.push('/foodrecord/foods')
}

function goToEdit() {
  router.push(`/foodrecord/foods/${foodId.value}/edit`)
}

watch(foodId, loadFood, { immediate: true })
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
