<script setup lang="ts">
import { onMounted, reactive, ref } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import { Plus, Refresh, Search } from '@element-plus/icons-vue'
import {
  FOOD_TYPE_OPTIONS,
  fetchFoods,
  getFoodTypeLabel,
  getFoodTypeTagType,
  type Food,
  type FoodQuery,
} from '@/api/food'

const router = useRouter()

const query = reactive<FoodQuery>({
  keyword: '',
  type: '',
})

const foods = ref<Food[]>([])
const loading = ref(false)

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

function handleSearch() {
  loadFoods()
}

function handleReset() {
  query.keyword = ''
  query.type = ''
  loadFoods()
}

function goToDetail(food: Food) {
  router.push(`/foods/${food.id}`)
}

function goToCreate() {
  router.push('/foods/new')
}

function goToEdit(food: Food) {
  router.push(`/foods/${food.id}/edit`)
}

onMounted(loadFoods)
</script>

<template>
  <div class="page">
    <div class="page-header">
      <h2 class="page-title">饮食列表</h2>
      <el-button type="primary" :icon="Plus" @click="goToCreate">新建饮食</el-button>
    </div>

    <div class="page-body">
      <div class="filter-bar">
        <el-input
          v-model="query.keyword"
          class="filter-keyword"
          placeholder="请输入饮食名称"
          :prefix-icon="Search"
          clearable
          @keyup.enter="handleSearch"
          @clear="handleSearch"
        />
        <el-select v-model="query.type" class="filter-type" placeholder="饮食类型" clearable>
          <el-option
            v-for="item in FOOD_TYPE_OPTIONS"
            :key="item.value"
            :label="item.label"
            :value="item.value"
          />
        </el-select>
        <el-button type="primary" :icon="Search" @click="handleSearch">查询</el-button>
        <el-button :icon="Refresh" @click="handleReset">重置</el-button>
      </div>

      <el-table
        v-loading="loading"
        :data="foods"
        class="food-table"
        row-key="id"
        @row-click="goToDetail"
      >
        <el-table-column prop="name" label="名称" min-width="220">
          <template #default="{ row }">
            <span class="food-name">{{ row.name }}</span>
          </template>
        </el-table-column>
        <el-table-column prop="type" label="类型" width="140">
          <template #default="{ row }">
            <el-tag :type="getFoodTypeTagType(row.type)" disable-transitions>
              {{ getFoodTypeLabel(row.type) }}
            </el-tag>
          </template>
        </el-table-column>
        <el-table-column prop="price" label="价格" width="120">
          <template #default="{ row }">¥{{ row.price.toFixed(2) }}</template>
        </el-table-column>
        <el-table-column prop="carbs" label="碳水" width="110">
          <template #default="{ row }">{{ row.carbs.toFixed(1) }} g</template>
        </el-table-column>
        <el-table-column prop="fat" label="脂肪" width="110">
          <template #default="{ row }">{{ row.fat.toFixed(1) }} g</template>
        </el-table-column>
        <el-table-column prop="protein" label="蛋白质" width="110">
          <template #default="{ row }">{{ row.protein.toFixed(1) }} g</template>
        </el-table-column>
        <el-table-column label="操作" width="180" fixed="right">
          <template #default="{ row }">
            <el-button link type="primary" @click.stop="goToDetail(row)">查看</el-button>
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

.page-body {
  padding: 16px;
}

.filter-bar {
  display: flex;
  flex-wrap: wrap;
  gap: 12px;
  margin-bottom: 16px;
}

.filter-keyword {
  width: 240px;
}

.filter-type {
  width: 160px;
}

.food-table {
  width: 100%;
}

.food-table :deep(.el-table__row) {
  cursor: pointer;
}

.food-name {
  color: #409eff;
}
</style>
