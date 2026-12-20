<template>
  <div class="app-container">
    <el-form :model="query" ref="queryRef" :inline="true" v-show="showSearch">
      <el-form-item label="饮食名称" prop="keyword">
        <el-input
          v-model="query.keyword"
          placeholder="请输入饮食名称"
          clearable
          style="width: 200px"
          @keyup.enter="handleSearch"
          @clear="handleSearch"
        />
      </el-form-item>
      <el-form-item label="饮食类型" prop="type">
        <el-select v-model="query.type" placeholder="请选择饮食类型" clearable style="width: 200px">
          <el-option
            v-for="item in FOOD_TYPE_OPTIONS"
            :key="item.value"
            :label="item.label"
            :value="item.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="Search" @click="handleSearch">搜索</el-button>
        <el-button icon="Refresh" @click="handleReset">重置</el-button>
      </el-form-item>
    </el-form>

    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button type="primary" plain icon="Plus" @click="goToCreate">新建饮食</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="warning" plain :icon="Setting" @click="goToFieldConfig">自定义字段</el-button>
      </el-col>
      <right-toolbar v-model:showSearch="showSearch" @queryTable="loadFoods" />
    </el-row>

    <el-table v-loading="loading" :data="foods" row-key="id">
      <el-table-column prop="name" label="名称" min-width="180" show-overflow-tooltip />
      <el-table-column prop="type" label="类型" width="100" align="center">
        <template #default="{ row }">
          <el-tag :type="getFoodTypeTagType(row.type)" disable-transitions>
            {{ getFoodTypeLabel(row.type) }}
          </el-tag>
        </template>
      </el-table-column>
      <el-table-column prop="price" label="价格" width="110" align="center">
        <template #default="{ row }">¥{{ row.price.toFixed(2) }}</template>
      </el-table-column>
      <el-table-column prop="carbs" label="碳水" width="110" align="center">
        <template #default="{ row }">{{ row.carbs.toFixed(1) }} g</template>
      </el-table-column>
      <el-table-column prop="fat" label="脂肪" width="110" align="center">
        <template #default="{ row }">{{ row.fat.toFixed(1) }} g</template>
      </el-table-column>
      <el-table-column prop="protein" label="蛋白质" width="110" align="center">
        <template #default="{ row }">{{ row.protein.toFixed(1) }} g</template>
      </el-table-column>
      <el-table-column prop="calories" label="热量" width="120" align="center">
        <template #default="{ row }">{{ row.calories.toFixed(1) }} kcal</template>
      </el-table-column>
      <el-table-column
        v-for="field in enabledFields"
        :key="field.id"
        :label="field.fieldName"
        :min-width="field.fieldType === 'textarea' ? 180 : 120"
        show-overflow-tooltip
      >
        <template #default="{ row }">{{ getCustomFieldText(row, field) }}</template>
      </el-table-column>
      <el-table-column label="操作" width="160" align="center" class-name="small-padding fixed-width">
        <template #default="{ row }">
          <el-button link type="primary" icon="View" @click="goToDetail(row)">详情</el-button>
          <el-button link type="primary" icon="Edit" @click="goToEdit(row)">修改</el-button>
        </template>
      </el-table-column>

      <template #empty>
        <el-empty description="暂无饮食数据" :image-size="90" />
      </template>
    </el-table>
  </div>
</template>

<script setup lang="ts">
import { onMounted, reactive, ref } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import { Setting } from '@element-plus/icons-vue'
import {
  FOOD_TYPE_OPTIONS,
  fetchFoods,
  getFoodTypeLabel,
  getFoodTypeTagType,
  type Food,
  type FoodQuery,
} from '@/api/foodrecord/food'
import { fetchFoodFields, type FoodField } from '@/api/foodrecord/field'

const router = useRouter()

const queryRef = ref()
const showSearch = ref(true)
const query = reactive<FoodQuery>({
  keyword: '',
  type: '',
})

const foods = ref<Food[]>([])
const enabledFields = ref<FoodField[]>([])
const loading = ref(false)

async function loadFields() {
  try {
    enabledFields.value = await fetchFoodFields('0')
  } catch (error) {
    ElMessage.error(error instanceof Error ? error.message : '加载自定义字段失败')
  }
}

async function loadFoods() {
  loading.value = true
  try {
    foods.value = await fetchFoods(query)
  } catch (error) {
    ElMessage.error(error instanceof Error ? error.message : '加载饮食列表失败')
  } finally {
    loading.value = false
  }
}

function getCustomFieldText(row: Food, field: FoodField): string {
  const value = row.customFields?.[field.fieldKey]
  if (value === undefined || value === null || value === '') {
    return '-'
  }
  return String(value)
}

function handleSearch() {
  loadFoods()
}

function handleReset() {
  query.keyword = ''
  query.type = ''
  loadFoods()
}

function goToDetail(food: Food) {
  router.push(`/foodrecord/foods/${food.id}`)
}

function goToCreate() {
  router.push('/foodrecord/foods/new')
}

function goToEdit(food: Food) {
  router.push(`/foodrecord/foods/${food.id}/edit`)
}

function goToFieldConfig() {
  router.push('/foodrecord/foods/fields')
}

onMounted(() => {
  loadFields()
  loadFoods()
})
</script>
