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
        label-width="90px"
        class="food-form"
        @submit.prevent="handleSubmit"
      >
        <el-form-item label="名称" prop="name">
          <el-input v-model="form.name" placeholder="请输入饮食名称" maxlength="50" show-word-limit />
        </el-form-item>

        <el-form-item label="类型" prop="type">
          <el-radio-group v-model="form.type">
            <el-radio v-for="item in FOOD_TYPE_OPTIONS" :key="item.value" :value="item.value">
              {{ item.label }}
            </el-radio>
          </el-radio-group>
        </el-form-item>

        <el-form-item label="价格" prop="price">
          <el-input-number
            v-model="form.price"
            :min="0"
            :precision="2"
            :step="1"
            controls-position="right"
            class="number-input"
          />
          <span class="unit">元</span>
        </el-form-item>

        <el-form-item label="碳水" prop="carbs">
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

        <el-form-item label="脂肪" prop="fat">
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

        <el-form-item label="蛋白质" prop="protein">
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

        <el-form-item label="热量">
          <div class="calories-preview">
            <span class="calories-value">{{ caloriesPreview.toFixed(1) }} kcal</span>
            <span class="calories-tip">按碳水 4 kcal/g、脂肪 9 kcal/g、蛋白质 4 kcal/g 自动计算</span>
          </div>
        </el-form-item>

        <el-form-item
          v-for="field in fields"
          :key="field.id"
          :label="field.fieldName"
          :prop="`customFields.${field.fieldKey}`"
          :rules="getFieldRules(field)"
        >
          <el-input
            v-if="field.fieldType === 'text'"
            v-model="form.customFields[field.fieldKey]"
            :placeholder="`请输入${field.fieldName}`"
            maxlength="100"
          />
          <el-input
            v-else-if="field.fieldType === 'textarea'"
            v-model="form.customFields[field.fieldKey]"
            type="textarea"
            :rows="3"
            :placeholder="`请输入${field.fieldName}`"
            maxlength="500"
            show-word-limit
          />
          <el-input-number
            v-else-if="field.fieldType === 'number'"
            v-model="form.customFields[field.fieldKey]"
            controls-position="right"
            class="number-input"
          />
          <el-date-picker
            v-else-if="field.fieldType === 'date'"
            v-model="form.customFields[field.fieldKey]"
            type="date"
            value-format="YYYY-MM-DD"
            :placeholder="`请选择${field.fieldName}`"
            class="full-width"
          />
          <el-select
            v-else-if="field.fieldType === 'select'"
            v-model="form.customFields[field.fieldKey]"
            :placeholder="`请选择${field.fieldName}`"
            clearable
            class="full-width"
          >
            <el-option v-for="option in field.options" :key="option" :label="option" :value="option" />
          </el-select>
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
  calculateCalories,
  createFood,
  fetchFood,
  updateFood,
  type FoodPayload,
  type FoodType,
} from '@/api/foodrecord/food'
import { fetchFoodFields, type FoodField } from '@/api/foodrecord/field'

interface FoodFormState {
  name: string
  type: FoodType
  price: number
  carbs: number
  fat: number
  protein: number
  customFields: Record<string, any>
}

const route = useRoute()
const router = useRouter()

const isEdit = computed(() => Boolean(route.params.id))
const foodId = computed(() => String(route.params.id ?? ''))
const pageTitle = computed(() => (isEdit.value ? '修改饮食' : '新增饮食'))

const formRef = ref<FormInstance>()
const loading = ref(false)
const saving = ref(false)
const fields = ref<FoodField[]>([])

const form = reactive<FoodFormState>({
  name: '',
  type: 'takeout',
  price: 0,
  carbs: 0,
  fat: 0,
  protein: 0,
  customFields: {},
})

const caloriesPreview = computed(() => calculateCalories(form.carbs, form.fat, form.protein))

const rules: FormRules = {
  name: [{ required: true, message: '请输入饮食名称', trigger: 'blur' }],
  type: [{ required: true, message: '请选择饮食类型', trigger: 'change' }],
  price: [{ required: true, message: '请输入价格', trigger: 'blur' }],
  carbs: [{ required: true, message: '请输入碳水含量', trigger: 'blur' }],
  fat: [{ required: true, message: '请输入脂肪含量', trigger: 'blur' }],
  protein: [{ required: true, message: '请输入蛋白质含量', trigger: 'blur' }],
}

function getFieldRules(field: FoodField) {
  if (!field.required) {
    return []
  }
  const trigger = ['select', 'date'].includes(field.fieldType) ? 'change' : 'blur'
  const action = ['select', 'date'].includes(field.fieldType) ? '请选择' : '请输入'
  return [{ required: true, message: `${action}${field.fieldName}`, trigger }]
}

function defaultValue(field: FoodField) {
  return field.fieldType === 'number' ? undefined : ''
}

function initFieldDefaults() {
  fields.value.forEach((field) => {
    if (!(field.fieldKey in form.customFields)) {
      form.customFields[field.fieldKey] = defaultValue(field)
    }
  })
}

async function loadFields() {
  try {
    fields.value = await fetchFoodFields('0')
  } catch (error) {
    ElMessage.error(error instanceof Error ? error.message : '加载自定义字段失败')
  }
}

async function loadFood() {
  try {
    const food = await fetchFood(foodId.value)
    form.name = food.name
    form.type = food.type
    form.price = food.price
    form.carbs = food.carbs
    form.fat = food.fat
    form.protein = food.protein
    form.customFields = { ...(food.customFields ?? {}) }
    initFieldDefaults()
  } catch (error) {
    ElMessage.error(error instanceof Error ? error.message : '加载饮食信息失败')
    router.replace('/foodrecord/foods')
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

  saving.value = true
  try {
    const payload: FoodPayload = {
      name: form.name.trim(),
      type: form.type,
      price: form.price,
      carbs: form.carbs,
      fat: form.fat,
      protein: form.protein,
      customFields: { ...form.customFields },
    }

    const food = isEdit.value
      ? await updateFood(foodId.value, payload)
      : await createFood(payload)

    ElMessage.success(isEdit.value ? '修改成功' : '新增成功')
    router.push(`/foodrecord/foods/${food.id}`)
  } catch (error) {
    ElMessage.error(error instanceof Error ? error.message : '保存失败')
  } finally {
    saving.value = false
  }
}

function handleCancel() {
  router.push('/foodrecord/foods')
}

function goBack() {
  router.push('/foodrecord/foods')
}

onMounted(async () => {
  loading.value = true
  try {
    await loadFields()
    if (isEdit.value) {
      await loadFood()
    } else {
      initFieldDefaults()
    }
  } finally {
    loading.value = false
  }
})
</script>

<style scoped>
.card-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.food-form {
  max-width: 560px;
  padding-top: 10px;
}

.number-input {
  width: 180px;
}

.unit {
  margin-left: 8px;
  color: #606266;
}

.full-width {
  width: 100%;
}

.calories-preview {
  display: flex;
  align-items: center;
  gap: 10px;
}

.calories-value {
  color: #e6a23c;
  font-size: 15px;
  font-weight: 600;
}

.calories-tip {
  color: #909399;
  font-size: 12px;
}
</style>
