<template>
  <div class="app-container">
    <el-card shadow="never">
      <template #header>
        <div class="card-header">
          <span>{{ pageTitle }}</span>
          <el-button :icon="ArrowLeft" link type="primary" @click="goBack">返回列表</el-button>
        </div>
      </template>

      <el-form
        ref="formRef"
        v-loading="loading"
        :model="form"
        :rules="rules"
        label-width="100px"
        class="record-form"
        @submit.prevent="handleSubmit"
      >
        <el-form-item label="日期" prop="date">
          <el-date-picker
            v-model="form.date"
            type="date"
            placeholder="请选择日期"
            value-format="YYYY-MM-DD"
            :clearable="false"
            class="full-width"
          />
        </el-form-item>

        <el-form-item label="时段" prop="period">
          <el-radio-group v-model="form.period">
            <el-radio v-for="item in MEAL_PERIOD_OPTIONS" :key="item.value" :value="item.value">
              {{ item.label }}
            </el-radio>
          </el-radio-group>
        </el-form-item>

        <el-form-item label="饮食" prop="source">
          <el-radio-group v-model="form.source">
            <el-radio value="existing">选择现有饮食</el-radio>
            <el-radio value="new">新建饮食</el-radio>
          </el-radio-group>
        </el-form-item>

        <template v-if="form.source === 'existing'">
          <el-form-item label="选择饮食" prop="foodId">
            <el-select
              v-model="form.foodId"
              filterable
              placeholder="请选择饮食"
              class="full-width"
              @change="handleFoodChange"
            >
              <el-option
                v-for="food in foods"
                :key="food.id"
                :label="food.name"
                :value="food.id"
              >
                <div class="food-option">
                  <span>{{ food.name }}</span>
                  <span class="food-option-meta">
                    {{ getFoodTypeLabel(food.type) }} · ¥{{ food.price.toFixed(2) }}
                  </span>
                </div>
              </el-option>
            </el-select>
          </el-form-item>
        </template>

        <template v-else>
          <el-alert
            class="new-food-tip"
            type="info"
            :closable="false"
            show-icon
            title="保存后会同时把新饮食加入饮食列表，并生成一条饮食记录"
          />

          <el-form-item label="饮食名称" prop="name">
            <el-input v-model="form.name" placeholder="请输入饮食名称" maxlength="50" />
          </el-form-item>

          <el-form-item label="饮食类型" prop="type">
            <el-radio-group v-model="form.type">
              <el-radio v-for="item in FOOD_TYPE_OPTIONS" :key="item.value" :value="item.value">
                {{ item.label }}
              </el-radio>
            </el-radio-group>
          </el-form-item>

          <el-form-item label="饮食价格" prop="price">
            <el-input-number
              v-model="form.price"
              :min="0"
              :precision="2"
              :step="1"
              controls-position="right"
              class="number-input"
              @change="handlePriceChange"
            />
            <span class="unit">元</span>
          </el-form-item>

          <el-form-item label="碳水">
            <el-input-number
              v-model="form.carbs"
              :min="0"
              :precision="1"
              :step="1"
              controls-position="right"
              class="number-input"
            />
            <span class="unit">克</span>
          </el-form-item>

          <el-form-item label="脂肪">
            <el-input-number
              v-model="form.fat"
              :min="0"
              :precision="1"
              :step="1"
              controls-position="right"
              class="number-input"
            />
            <span class="unit">克</span>
          </el-form-item>

          <el-form-item label="蛋白质">
            <el-input-number
              v-model="form.protein"
              :min="0"
              :precision="1"
              :step="1"
              controls-position="right"
              class="number-input"
            />
            <span class="unit">克</span>
          </el-form-item>
        </template>

        <el-form-item label="金额" prop="amount">
          <el-input-number
            v-model="form.amount"
            :min="0"
            :precision="2"
            :step="1"
            controls-position="right"
            class="number-input"
          />
          <span class="unit">元</span>
        </el-form-item>

        <el-form-item>
          <el-button type="primary" :loading="saving" @click="handleSubmit">保存</el-button>
          <el-button :disabled="saving" @click="handleCancel">取消</el-button>
        </el-form-item>
      </el-form>
    </el-card>
  </div>
</template>

<script setup lang="ts">
import { computed, onMounted, reactive, ref } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { ElMessage, type FormInstance, type FormRules } from 'element-plus'
import { ArrowLeft } from '@element-plus/icons-vue'
import {
  FOOD_TYPE_OPTIONS,
  createFood,
  fetchFoods,
  getFoodTypeLabel,
  type Food,
  type FoodType,
} from '@/api/foodrecord/food'
import {
  MEAL_PERIOD_OPTIONS,
  createRecord,
  fetchRecord,
  updateRecord,
  type MealPeriod,
} from '@/api/foodrecord/record'
import { formatDateKey } from '@/utils/foodrecord/format'

interface RecordFormState {
  date: string
  period: MealPeriod
  source: 'existing' | 'new'
  foodId: string
  amount: number
  name: string
  type: FoodType
  price: number
  carbs: number
  fat: number
  protein: number
}

const route = useRoute()
const router = useRouter()

const isEdit = computed(() => Boolean(route.params.id))
const recordId = computed(() => String(route.params.id ?? ''))
const pageTitle = computed(() => (isEdit.value ? '修改饮食记录' : '新增饮食记录'))

const formRef = ref<FormInstance>()
const foods = ref<Food[]>([])
const loading = ref(false)
const saving = ref(false)

const form = reactive<RecordFormState>({
  date: formatDateKey(new Date()),
  period: 'lunch',
  source: 'existing',
  foodId: '',
  amount: 0,
  name: '',
  type: 'takeout',
  price: 0,
  carbs: 0,
  fat: 0,
  protein: 0,
})

const rules: FormRules<RecordFormState> = {
  date: [{ required: true, message: '请选择日期', trigger: 'change' }],
  period: [{ required: true, message: '请选择时段', trigger: 'change' }],
  foodId: [{ required: true, message: '请选择饮食', trigger: 'change' }],
  amount: [{ required: true, message: '请输入金额', trigger: 'blur' }],
  name: [{ required: true, message: '请输入饮食名称', trigger: 'blur' }],
  price: [{ required: true, message: '请输入饮食价格', trigger: 'blur' }],
}

const selectedFood = computed(() => foods.value.find((food) => food.id === form.foodId))

async function loadData() {
  loading.value = true
  try {
    foods.value = await fetchFoods()

    if (isEdit.value) {
      const record = await fetchRecord(recordId.value)
      form.date = record.date
      form.period = record.period
      form.source = 'existing'
      form.foodId = record.foodId
      form.amount = record.amount

      const food = foods.value.find((item) => item.id === record.foodId)
      if (food) {
        fillFoodFields(food)
      }
    }
  } catch (error) {
    ElMessage.error(error instanceof Error ? error.message : '加载数据失败')
    router.replace('/foodrecord/records')
  } finally {
    loading.value = false
  }
}

function fillFoodFields(food: Food) {
  form.name = food.name
  form.type = food.type
  form.price = food.price
  form.carbs = food.carbs
  form.fat = food.fat
  form.protein = food.protein
}

function handleFoodChange(foodId: string) {
  const food = foods.value.find((item) => item.id === foodId)
  if (food) {
    form.amount = food.price
    fillFoodFields(food)
  }
}

function handlePriceChange(value: number | undefined) {
  if (typeof value === 'number') {
    form.amount = value
  }
}

async function handleSubmit() {
  if (!formRef.value) {
    return
  }

  const valid = await formRef.value.validate().catch(() => false)
  if (!valid) {
    return
  }

  if (!form.date) {
    return
  }

  saving.value = true
  try {
    let foodId = form.foodId
    let foodName = selectedFood.value?.name ?? ''

    if (form.source === 'new') {
      const createdFood = await createFood({
        name: form.name.trim(),
        type: form.type,
        price: form.price,
        carbs: form.carbs,
        fat: form.fat,
        protein: form.protein,
      })
      foodId = createdFood.id
      foodName = createdFood.name
    }

    if (!foodId || !foodName) {
      throw new Error('请选择饮食')
    }

    const payload = {
      foodId,
      foodName,
      amount: form.amount,
      date: form.date,
      period: form.period,
    }

    const record = isEdit.value
      ? await updateRecord(recordId.value, payload)
      : await createRecord(payload)

    ElMessage.success(
      form.source === 'new' ? '已新建饮食并生成记录' : isEdit.value ? '修改成功' : '新增成功',
    )
    router.push(`/foodrecord/records/${record.id}`)
  } catch (error) {
    ElMessage.error(error instanceof Error ? error.message : '保存失败')
  } finally {
    saving.value = false
  }
}

function handleCancel() {
  router.push('/foodrecord/records')
}

function goBack() {
  router.push('/foodrecord/records')
}

onMounted(loadData)
</script>

<style scoped>
.card-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.record-form {
  max-width: 640px;
  padding-top: 10px;
}

.full-width {
  width: 100%;
}

.number-input {
  width: 180px;
}

.unit {
  margin-left: 8px;
  color: #606266;
}

.food-option {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 24px;
}

.food-option-meta {
  color: #909399;
  font-size: 12px;
}

.new-food-tip {
  margin-bottom: 18px;
}
</style>
