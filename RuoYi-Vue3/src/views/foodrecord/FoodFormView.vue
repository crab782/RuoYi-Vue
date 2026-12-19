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
} from '@/api/foodrecord/food'

const route = useRoute()
const router = useRouter()

const isEdit = computed(() => Boolean(route.params.id))
const foodId = computed(() => String(route.params.id ?? ''))
const pageTitle = computed(() => (isEdit.value ? '修改饮食' : '新增饮食'))

const formRef = ref<FormInstance>()
const loading = ref(false)
const saving = ref(false)

const form = reactive<FoodPayload>({
  name: '',
  type: 'takeout',
  price: 0,
  carbs: 0,
  fat: 0,
  protein: 0,
})

const caloriesPreview = computed(() => calculateCalories(form.carbs, form.fat, form.protein))

const rules: FormRules<FoodPayload> = {
  name: [{ required: true, message: '请输入饮食名称', trigger: 'blur' }],
  type: [{ required: true, message: '请选择饮食类型', trigger: 'change' }],
  price: [{ required: true, message: '请输入价格', trigger: 'blur' }],
  carbs: [{ required: true, message: '请输入碳水含量', trigger: 'blur' }],
  fat: [{ required: true, message: '请输入脂肪含量', trigger: 'blur' }],
  protein: [{ required: true, message: '请输入蛋白质含量', trigger: 'blur' }],
}

async function loadFood() {
  loading.value = true
  try {
    const food = await fetchFood(foodId.value)
    form.name = food.name
    form.type = food.type
    form.price = food.price
    form.carbs = food.carbs
    form.fat = food.fat
    form.protein = food.protein
  } catch (error) {
    ElMessage.error(error instanceof Error ? error.message : '加载饮食信息失败')
    router.replace('/foodrecord/foods')
  } finally {
    loading.value = false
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

onMounted(() => {
  if (isEdit.value) {
    loadFood()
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
