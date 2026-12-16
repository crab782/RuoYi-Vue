<script setup lang="ts">
import { computed, onBeforeUnmount, onMounted, reactive, ref } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage, type FormInstance, type FormRules } from 'element-plus'
import { ArrowLeft } from '@element-plus/icons-vue'
import {
  FOOD_TYPE_OPTIONS,
  createFood,
  fetchFoods,
  getFoodTypeLabel,
  getFoodTypeTagType,
  type Food,
  type FoodType,
} from '@/api/food'
import {
  MEAL_PERIOD_OPTIONS,
  createRecords,
  type MealPeriod,
  type RecordPayload,
} from '@/api/record'
import { formatDateKey } from '@/utils/format'

interface QuickFormState {
  month: Date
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

interface CellPosition {
  row: number
  col: number
}

const WEEKDAY_LABELS = ['日', '一', '二', '三', '四', '五', '六'] as const

const router = useRouter()

const formRef = ref<FormInstance>()
const foods = ref<Food[]>([])
const loading = ref(false)
const saving = ref(false)

const form = reactive<QuickFormState>({
  month: new Date(),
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

const rules: FormRules<QuickFormState> = {
  foodId: [{ required: true, message: '请选择饮食', trigger: 'change' }],
  amount: [{ required: true, message: '请输入金额', trigger: 'blur' }],
  name: [{ required: true, message: '请输入饮食名称', trigger: 'blur' }],
  price: [{ required: true, message: '请输入饮食价格', trigger: 'blur' }],
}

const selected = ref<Set<string>>(new Set())

const selectedFood = computed(() => foods.value.find((food) => food.id === form.foodId))

const days = computed(() => {
  const year = form.month.getFullYear()
  const month = form.month.getMonth()
  const count = new Date(year, month + 1, 0).getDate()

  return Array.from({ length: count }, (_, index) => {
    const day = index + 1
    const date = new Date(year, month, day)
    return {
      day,
      weekday: WEEKDAY_LABELS[date.getDay()] ?? '',
      dateKey: formatDateKey(date),
      isWeekend: date.getDay() === 0 || date.getDay() === 6,
    }
  })
})

const allKeys = computed(() =>
  days.value.flatMap((day) =>
    MEAL_PERIOD_OPTIONS.map((period) => cellKey(day.dateKey, period.value)),
  ),
)

const selectedCount = computed(() => selected.value.size)
const allSelected = computed(
  () => allKeys.value.length > 0 && allKeys.value.every((key) => selected.value.has(key)),
)
const masterIndeterminate = computed(() => selectedCount.value > 0 && !allSelected.value)

// ---------------------------------------------------------------------------
// 矩阵选择
// ---------------------------------------------------------------------------

function cellKey(dateKey: string, period: MealPeriod): string {
  return `${dateKey}|${period}`
}

function isSelected(dateKey: string, period: MealPeriod): boolean {
  return selected.value.has(cellKey(dateKey, period))
}

function columnKeys(period: MealPeriod): string[] {
  return days.value.map((day) => cellKey(day.dateKey, period))
}

function rowKeys(dateKey: string): string[] {
  return MEAL_PERIOD_OPTIONS.map((period) => cellKey(dateKey, period.value))
}

function isColumnAll(period: MealPeriod): boolean {
  const keys = columnKeys(period)
  return keys.length > 0 && keys.every((key) => selected.value.has(key))
}

function isColumnIndeterminate(period: MealPeriod): boolean {
  const keys = columnKeys(period)
  return keys.some((key) => selected.value.has(key)) && !keys.every((key) => selected.value.has(key))
}

function isRowAll(dateKey: string): boolean {
  return rowKeys(dateKey).every((key) => selected.value.has(key))
}

function isRowIndeterminate(dateKey: string): boolean {
  const keys = rowKeys(dateKey)
  return keys.some((key) => selected.value.has(key)) && !keys.every((key) => selected.value.has(key))
}

function toggleKeys(keys: string[]) {
  const next = new Set(selected.value)
  if (keys.every((key) => next.has(key))) {
    keys.forEach((key) => next.delete(key))
  } else {
    keys.forEach((key) => next.add(key))
  }
  selected.value = next
}

function toggleColumn(period: MealPeriod) {
  toggleKeys(columnKeys(period))
}

function toggleRow(dateKey: string) {
  toggleKeys(rowKeys(dateKey))
}

function toggleAll() {
  selected.value = allSelected.value ? new Set() : new Set(allKeys.value)
}

function clearSelection() {
  selected.value = new Set()
}

function handleMonthChange() {
  clearSelection()
}

// ---------------------------------------------------------------------------
// 拖拽框选
// ---------------------------------------------------------------------------

let dragging = false
let dragMoved = false
let dragStart: CellPosition | null = null
let dragBase: Set<string> = new Set()
/** 根据起点单元格的状态决定这次拖拽是选中还是取消 */
let dragMode: 'add' | 'remove' = 'add'

function onCellMouseDown(row: number, col: number, event: MouseEvent) {
  if (event.button !== 0) {
    return
  }
  event.preventDefault()

  dragging = true
  dragMoved = false
  dragStart = { row, col }
  dragBase = new Set(selected.value)

  const day = days.value[row]
  const period = MEAL_PERIOD_OPTIONS[col]
  dragMode =
    day && period && dragBase.has(cellKey(day.dateKey, period.value)) ? 'remove' : 'add'
}

function onCellMouseEnter(row: number, col: number) {
  if (!dragging || !dragStart) {
    return
  }

  if (row !== dragStart.row || col !== dragStart.col) {
    dragMoved = true
  }
  if (!dragMoved) {
    return
  }

  const next = new Set(dragBase)
  const rowStart = Math.min(dragStart.row, row)
  const rowEnd = Math.max(dragStart.row, row)
  const colStart = Math.min(dragStart.col, col)
  const colEnd = Math.max(dragStart.col, col)

  for (let r = rowStart; r <= rowEnd; r += 1) {
    const day = days.value[r]
    if (!day) {
      continue
    }
    for (let c = colStart; c <= colEnd; c += 1) {
      const period = MEAL_PERIOD_OPTIONS[c]
      if (period) {
        const key = cellKey(day.dateKey, period.value)
        if (dragMode === 'remove') {
          next.delete(key)
        } else {
          next.add(key)
        }
      }
    }
  }

  selected.value = next
}

function finishDrag() {
  if (!dragging) {
    return
  }

  if (!dragMoved && dragStart) {
    const day = days.value[dragStart.row]
    const period = MEAL_PERIOD_OPTIONS[dragStart.col]
    if (day && period) {
      const key = cellKey(day.dateKey, period.value)
      const next = new Set(dragBase)
      if (next.has(key)) {
        next.delete(key)
      } else {
        next.add(key)
      }
      selected.value = next
    }
  }

  dragging = false
  dragMoved = false
  dragStart = null
  dragBase = new Set()
  dragMode = 'add'
}

// ---------------------------------------------------------------------------
// 数据与保存
// ---------------------------------------------------------------------------

async function loadFoods() {
  loading.value = true
  try {
    foods.value = await fetchFoods()
  } catch (error) {
    ElMessage.error(error instanceof Error ? error.message : '加载饮食列表失败')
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

async function handleSave() {
  if (selectedCount.value === 0) {
    ElMessage.warning('请先在表格中选择时段')
    return
  }
  if (!formRef.value) {
    return
  }

  const valid = await formRef.value.validate().catch(() => false)
  if (!valid) {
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

    const payloads: RecordPayload[] = [...selected.value].map((key) => {
      const separator = key.indexOf('|')
      const date = key.slice(0, separator)
      const period = key.slice(separator + 1) as MealPeriod
      return {
        foodId,
        foodName,
        amount: form.amount,
        date,
        period,
      }
    })

    await createRecords(payloads)
    ElMessage.success(`已添加 ${payloads.length} 条饮食记录`)
    router.push('/records')
  } catch (error) {
    ElMessage.error(error instanceof Error ? error.message : '保存失败')
  } finally {
    saving.value = false
  }
}

function goBack() {
  router.push('/records')
}

onMounted(() => {
  loadFoods()
  window.addEventListener('mouseup', finishDrag)
})

onBeforeUnmount(() => {
  window.removeEventListener('mouseup', finishDrag)
})
</script>

<template>
  <div class="page">
    <div class="page-header">
      <div class="header-left">
        <el-button :icon="ArrowLeft" text @click="goBack">返回列表</el-button>
        <h2 class="page-title">快速记录</h2>
      </div>
    </div>

    <div v-loading="loading" class="page-body">
      <el-form
        ref="formRef"
        :model="form"
        :rules="rules"
        label-width="100px"
        class="config-form"
        @submit.prevent="handleSave"
      >
        <el-form-item label="月份">
          <el-date-picker
            v-model="form.month"
            type="month"
            :clearable="false"
            @change="handleMonthChange"
          />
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
              class="food-select"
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
            title="保存后会同时把新饮食加入饮食列表，并按所选时段生成记录"
          />

          <el-form-item label="饮食名称" prop="name">
            <el-input v-model="form.name" placeholder="请输入饮食名称" maxlength="50" />
          </el-form-item>

          <el-form-item label="饮食类型">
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
          <span class="unit">元 / 每条记录</span>
        </el-form-item>
      </el-form>

      <div class="matrix-toolbar">
        <div class="matrix-summary">
          已选 <strong>{{ selectedCount }}</strong> 个时段
          <span class="matrix-tip">单击切换，按住拖拽可框选；表头复选框可整列/整月选择</span>
        </div>
        <div class="matrix-actions">
          <el-button v-if="selectedCount > 0" text @click="clearSelection">
            清空选择
          </el-button>
          <el-button
            type="primary"
            :loading="saving"
            :disabled="selectedCount === 0"
            @click="handleSave"
          >
            保存记录
          </el-button>
        </div>
      </div>

      <div class="matrix-wrap">
        <table class="matrix">
          <thead>
            <tr>
              <th class="matrix-corner">
                <el-checkbox
                  :model-value="allSelected"
                  :indeterminate="masterIndeterminate"
                  @change="toggleAll"
                />
              </th>
              <th v-for="period in MEAL_PERIOD_OPTIONS" :key="period.value" class="period-head">
                <el-checkbox
                  :model-value="isColumnAll(period.value)"
                  :indeterminate="isColumnIndeterminate(period.value)"
                  @change="toggleColumn(period.value)"
                />
                <span>{{ period.label }}</span>
              </th>
            </tr>
          </thead>
          <tbody>
            <tr v-for="(day, rowIndex) in days" :key="day.dateKey">
              <th class="matrix-day" :class="{ weekend: day.isWeekend }">
                <el-checkbox
                  :model-value="isRowAll(day.dateKey)"
                  :indeterminate="isRowIndeterminate(day.dateKey)"
                  @change="toggleRow(day.dateKey)"
                />
                <span class="day-number">{{ day.day }}</span>
                <span class="day-weekday">周{{ day.weekday }}</span>
              </th>
              <td
                v-for="(period, colIndex) in MEAL_PERIOD_OPTIONS"
                :key="period.value"
                :class="{ selected: isSelected(day.dateKey, period.value) }"
                @mousedown="onCellMouseDown(rowIndex, colIndex, $event)"
                @mouseenter="onCellMouseEnter(rowIndex, colIndex)"
              />
            </tr>
          </tbody>
        </table>
      </div>

      <div class="matrix-footer">
        <el-tag
          v-if="form.source === 'existing' && selectedFood"
          :type="getFoodTypeTagType(selectedFood.type)"
          disable-transitions
        >
          {{ selectedFood.name }} · ¥{{ selectedFood.price.toFixed(2) }}
        </el-tag>
        <span v-if="form.source === 'new' && form.name" class="new-food-label">
          新饮食：{{ form.name }} · ¥{{ form.price.toFixed(2) }}
        </span>
      </div>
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
  padding: 20px;
}

.config-form {
  max-width: 680px;
}

.food-select {
  width: 100%;
  max-width: 420px;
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

.matrix-toolbar {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 16px;
  margin: 8px 0 12px;
}

.matrix-summary {
  color: #303133;
}

.matrix-summary strong {
  color: #409eff;
  font-weight: 600;
}

.matrix-tip {
  margin-left: 12px;
  color: #909399;
  font-size: 12px;
}

.matrix-actions {
  display: flex;
  align-items: center;
  gap: 8px;
}

.matrix-wrap {
  max-height: 540px;
  overflow: auto;
  border: 1px solid #dcdfe6;
  border-radius: 4px;
}

.matrix {
  width: 100%;
  min-width: 640px;
  border-collapse: separate;
  border-spacing: 0;
  table-layout: fixed;
  user-select: none;
}

.matrix th,
.matrix td {
  height: 38px;
  padding: 0;
  border-right: 1px solid #e4e7ed;
  border-bottom: 1px solid #e4e7ed;
}

.matrix thead th {
  position: sticky;
  top: 0;
  z-index: 2;
  background-color: #f5f7fa;
  color: #303133;
  font-weight: 500;
  text-align: center;
}

.matrix-corner,
.matrix-day {
  position: sticky;
  left: 0;
  z-index: 1;
  width: 150px;
  background-color: #fafafa;
  text-align: left;
}

.matrix thead .matrix-corner {
  z-index: 3;
  text-align: center;
}

.matrix-corner :deep(.el-checkbox),
.matrix-day :deep(.el-checkbox),
.period-head :deep(.el-checkbox) {
  margin-right: 6px;
}

.matrix-day {
  padding: 0 12px;
}

.matrix-day.weekend {
  color: #e6a23c;
}

.day-number {
  display: inline-block;
  min-width: 24px;
  font-weight: 600;
}

.day-weekday {
  margin-left: 4px;
  color: #909399;
  font-size: 12px;
}

.matrix-day.weekend .day-weekday {
  color: #e6a23c;
}

.matrix td {
  cursor: cell;
  background-color: #ffffff;
}

.matrix td:hover {
  background-color: #f5f7fa;
}

.matrix td.selected {
  position: relative;
  background-color: #ecf5ff;
  box-shadow: inset 0 0 0 1px #409eff;
}

.matrix td.selected::after {
  color: #409eff;
  font-size: 14px;
  font-weight: 700;
  content: '✓';
}

.matrix-footer {
  display: flex;
  flex-wrap: wrap;
  align-items: center;
  gap: 8px;
  min-height: 32px;
  margin-top: 12px;
}

.new-food-label {
  color: #606266;
  font-size: 13px;
}
</style>
