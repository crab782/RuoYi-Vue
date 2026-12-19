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
} from '@/api/foodrecord/food'
import {
  MEAL_PERIOD_OPTIONS,
  createRecords,
  fetchRecords,
  type FoodRecord,
  type MealPeriod,
  type RecordPayload,
} from '@/api/foodrecord/record'
import { formatDateKey } from '@/utils/foodrecord/format'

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

const router = useRouter()

const formRef = ref<FormInstance>()
const foods = ref<Food[]>([])
const records = ref<FoodRecord[]>([])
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

/** 当前所选饮食对应的已有记录（兼容按名称匹配的旧数据） */
const matchingRecords = computed(() => {
  if (form.source !== 'existing' || !form.foodId) {
    return []
  }

  const foodName = selectedFood.value?.name
  return records.value.filter(
    (record) =>
      record.foodId === form.foodId || (foodName !== undefined && record.foodName === foodName),
  )
})

/** 当前所选饮食在各日期+时段的已有记录条数 */
const existingCounts = computed(() => {
  const counts = new Map<string, number>()
  matchingRecords.value.forEach((record) => {
    const key = cellKey(record.date, record.period)
    counts.set(key, (counts.get(key) ?? 0) + 1)
  })
  return counts
})

const currentMonthKey = computed(
  () => `${form.month.getFullYear()}-${String(form.month.getMonth() + 1).padStart(2, '0')}`,
)

const currentMonthExistingCount = computed(
  () => matchingRecords.value.filter((record) => record.date.startsWith(currentMonthKey.value)).length,
)

/** 其他有记录的月份中最近的一个，用于提示用户切换月份查看 */
const latestOtherMonth = computed(() => {
  const months = matchingRecords.value
    .filter((record) => !record.date.startsWith(currentMonthKey.value))
    .map((record) => record.date.slice(0, 7))
    .sort()

  return months[months.length - 1] ?? ''
})

const days = computed(() => {
  const year = form.month.getFullYear()
  const month = form.month.getMonth()
  const count = new Date(year, month + 1, 0).getDate()

  return Array.from({ length: count }, (_, index) => {
    const day = index + 1
    const date = new Date(year, month, day)
    return {
      day,
      label: `${month + 1}月${day}日`,
      dateKey: formatDateKey(date),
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

function getExistingCount(dateKey: string, period: MealPeriod): number {
  return existingCounts.value.get(cellKey(dateKey, period)) ?? 0
}

function isExisting(dateKey: string, period: MealPeriod): boolean {
  return getExistingCount(dateKey, period) > 0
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

function jumpToMonth(monthKey: string) {
  const [year, month] = monthKey.split('-')
  if (!year || !month) {
    return
  }
  form.month = new Date(Number(year), Number(month) - 1, 1)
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

  if (!dragMoved) {
    if (row === dragStart.row && col === dragStart.col) {
      return
    }
    dragMoved = true
    // 起点单元格也算拖动经过
    applyDragToCell(dragStart.row, dragStart.col)
  }

  applyDragToCell(row, col)
}

/** 只处理鼠标当前经过的单元格，避免斜向拖动时选中矩形范围内的无关单元格 */
function applyDragToCell(row: number, col: number) {
  const day = days.value[row]
  const period = MEAL_PERIOD_OPTIONS[col]
  if (!day || !period) {
    return
  }

  const key = cellKey(day.dateKey, period.value)
  const next = new Set(selected.value)
  if (dragMode === 'remove') {
    next.delete(key)
  } else {
    next.add(key)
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

async function loadData() {
  loading.value = true
  try {
    const [foodList, recordList] = await Promise.all([fetchFoods(), fetchRecords()])
    foods.value = foodList
    records.value = recordList
  } catch (error) {
    ElMessage.error(error instanceof Error ? error.message : '加载数据失败')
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
    router.push('/foodrecord/records')
  } catch (error) {
    ElMessage.error(error instanceof Error ? error.message : '保存失败')
  } finally {
    saving.value = false
  }
}

function goBack() {
  router.push('/foodrecord/records')
}

onMounted(() => {
  loadData()
  window.addEventListener('mouseup', finishDrag)
})

onBeforeUnmount(() => {
  window.removeEventListener('mouseup', finishDrag)
})
</script>

<template>
  <div class="app-container">
    <el-card shadow="never">
      <template #header>
        <div class="card-header">
          <span>快速记录</span>
          <el-button :icon="ArrowLeft" link type="primary" @click="goBack">返回列表</el-button>
        </div>
      </template>

      <div v-loading="loading" class="quick-body">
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

      <el-alert
        v-if="form.source === 'existing' && form.foodId && matchingRecords.length > 0"
        class="existing-tip"
        type="success"
        :closable="false"
        show-icon
        :title="`该饮食已有 ${matchingRecords.length} 条记录，当前月 ${currentMonthExistingCount} 条；同一天同一时段仍可继续添加`"
      />

      <div class="matrix-toolbar">
        <div class="matrix-summary">
          已选 <strong>{{ selectedCount }}</strong> 个新增时段
          <span class="matrix-tip">单击切换，按住拖拽经过单元格可连续选择/取消；表头复选框可整列/整月选择</span>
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

      <div v-if="form.source === 'existing' && form.foodId" class="matrix-legend">
        <span class="legend-swatch"></span>
        <span>
          已记录：该饮食共有 {{ matchingRecords.length }} 条记录，当前月已有
          {{ currentMonthExistingCount }} 条；绿色格子中的数字表示该时段已有条数，仍可重复添加
        </span>
        <el-button v-if="latestOtherMonth" link type="primary" @click="jumpToMonth(latestOtherMonth)">
          查看 {{ latestOtherMonth }} 的记录
        </el-button>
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
              <th class="matrix-day">
                <el-checkbox
                  :model-value="isRowAll(day.dateKey)"
                  :indeterminate="isRowIndeterminate(day.dateKey)"
                  @change="toggleRow(day.dateKey)"
                />
                <span class="day-label">{{ day.label }}</span>
              </th>
              <td
                v-for="(period, colIndex) in MEAL_PERIOD_OPTIONS"
                :key="period.value"
                :class="{
                  selected: isSelected(day.dateKey, period.value),
                  existing: isExisting(day.dateKey, period.value),
                }"
                :data-existing="getExistingCount(day.dateKey, period.value) || undefined"
                :title="
                  isExisting(day.dateKey, period.value)
                    ? `该饮食在这个时段已有 ${getExistingCount(day.dateKey, period.value)} 条记录，可继续添加`
                    : ''
                "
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
    </el-card>
  </div>
</template>

<style scoped>
.card-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.quick-body {
  padding: 4px 0;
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

.new-food-tip,
.existing-tip {
  margin-bottom: 18px;
  max-width: 680px;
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

.matrix-legend {
  display: flex;
  align-items: center;
  gap: 8px;
  margin-bottom: 8px;
  color: #606266;
  font-size: 12px;
}

.legend-swatch {
  width: 16px;
  height: 16px;
  background-color: #f0f9eb;
  border: 1px solid #b3e19d;
  box-shadow: inset 0 0 0 1px #b3e19d;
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

.day-label {
  font-weight: 600;
}

.matrix td {
  cursor: cell;
  background-color: #ffffff;
}

.matrix td:hover {
  background-color: #f5f7fa;
}

.matrix td.existing {
  background-color: #f0f9eb;
  box-shadow: inset 0 0 0 1px #b3e19d;
}

.matrix td.existing::after {
  color: #67c23a;
  font-size: 11px;
  font-weight: 600;
  content: attr(data-existing) '条';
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
