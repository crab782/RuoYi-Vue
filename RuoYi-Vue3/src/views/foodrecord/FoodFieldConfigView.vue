<template>
  <div class="app-container">
    <el-card shadow="never">
      <template #header>
        <div class="card-header">
          <span>饮食列表自定义字段</span>
          <el-button :icon="ArrowLeft" link type="primary" @click="goBack">返回饮食列表</el-button>
        </div>
      </template>

      <el-alert
        class="field-tip"
        type="info"
        :closable="false"
        show-icon
        title="启用后的字段会显示在新增/修改饮食表单和饮食列表中；关闭字段不会删除历史数据，重新启用即可恢复。"
      />

      <el-row :gutter="10" class="mb8">
        <el-col :span="1.5">
          <el-button type="primary" plain :icon="Plus" @click="openCreate">新增字段</el-button>
        </el-col>
      </el-row>

      <el-table v-loading="loading" :data="fields" row-key="id">
        <el-table-column prop="fieldName" label="字段名称" min-width="160" show-overflow-tooltip />
        <el-table-column prop="fieldType" label="字段类型" width="120" align="center">
          <template #default="{ row }">
            <el-tag disable-transitions>{{ getFoodFieldTypeLabel(row.fieldType) }}</el-tag>
          </template>
        </el-table-column>
        <el-table-column prop="required" label="必填" width="90" align="center">
          <template #default="{ row }">
            <el-tag :type="row.required ? 'danger' : 'info'" disable-transitions>
              {{ row.required ? '是' : '否' }}
            </el-tag>
          </template>
        </el-table-column>
        <el-table-column label="选项" min-width="180" show-overflow-tooltip>
          <template #default="{ row }">
            {{ row.options.length ? row.options.join(' / ') : '-' }}
          </template>
        </el-table-column>
        <el-table-column prop="sortOrder" label="排序" width="90" align="center" />
        <el-table-column label="状态" width="120" align="center">
          <template #default="{ row }">
            <el-switch
              v-model="row.status"
              active-value="0"
              inactive-value="1"
              inline-prompt
              active-text="启用"
              inactive-text="关闭"
              @change="handleStatusChange(row)"
            />
          </template>
        </el-table-column>
        <el-table-column label="操作" width="160" align="center" class-name="small-padding fixed-width">
          <template #default="{ row }">
            <el-button link type="primary" :icon="Edit" @click="openEdit(row)">编辑</el-button>
            <el-button link type="danger" :icon="Delete" @click="handleDelete(row)">删除</el-button>
          </template>
        </el-table-column>

        <template #empty>
          <el-empty description="还没有自定义字段，点击上方「新增字段」开始配置" :image-size="90" />
        </template>
      </el-table>
    </el-card>

    <el-dialog v-model="dialogVisible" :title="dialogTitle" width="520px" append-to-body destroy-on-close>
      <el-form ref="formRef" :model="form" :rules="rules" label-width="100px">
        <el-form-item label="字段名称" prop="fieldName">
          <el-input v-model="form.fieldName" placeholder="例如：备注、用餐地点、心情" maxlength="50" show-word-limit />
        </el-form-item>
        <el-form-item label="字段类型" prop="fieldType">
          <el-select v-model="form.fieldType" class="full-width" @change="handleTypeChange">
            <el-option
              v-for="item in FOOD_FIELD_TYPE_OPTIONS"
              :key="item.value"
              :label="item.label"
              :value="item.value"
            />
          </el-select>
        </el-form-item>
        <el-form-item v-if="form.fieldType === 'select'" label="下拉选项" prop="optionsText">
          <el-input
            v-model="form.optionsText"
            type="textarea"
            :rows="4"
            placeholder="每行一个选项，例如：&#10;居家&#10;外卖&#10;堂食"
          />
        </el-form-item>
        <el-form-item label="是否必填" prop="required">
          <el-switch v-model="form.required" />
        </el-form-item>
        <el-form-item label="排序" prop="sortOrder">
          <el-input-number v-model="form.sortOrder" :min="0" :step="1" controls-position="right" />
          <span class="sort-tip">数字越小越靠前</span>
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button :disabled="saving" @click="dialogVisible = false">取消</el-button>
        <el-button type="primary" :loading="saving" @click="handleSubmit">保存</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script setup lang="ts">
import { computed, onMounted, reactive, ref } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage, ElMessageBox, type FormInstance, type FormRules } from 'element-plus'
import { ArrowLeft, Delete, Edit, Plus } from '@element-plus/icons-vue'
import {
  FOOD_FIELD_TYPE_OPTIONS,
  createFoodField,
  deleteFoodField,
  fetchFoodFields,
  getFoodFieldTypeLabel,
  updateFoodField,
  updateFoodFieldStatus,
  type FoodField,
  type FoodFieldType,
} from '@/api/foodrecord/field'

const router = useRouter()

const loading = ref(false)
const saving = ref(false)
const fields = ref<FoodField[]>([])

const dialogVisible = ref(false)
const editingId = ref('')
const dialogTitle = computed(() => (editingId.value ? '编辑字段' : '新增字段'))
const formRef = ref<FormInstance>()

interface FieldFormState {
  fieldName: string
  fieldType: FoodFieldType
  required: boolean
  optionsText: string
  sortOrder: number
}

const form = reactive<FieldFormState>({
  fieldName: '',
  fieldType: 'text',
  required: false,
  optionsText: '',
  sortOrder: 0,
})

const rules: FormRules<FieldFormState> = {
  fieldName: [{ required: true, message: '请输入字段名称', trigger: 'blur' }],
  fieldType: [{ required: true, message: '请选择字段类型', trigger: 'change' }],
  optionsText: [
    {
      validator: (_rule, value, callback) => {
        if (form.fieldType === 'select' && !parseOptions(value).length) {
          callback(new Error('请至少填写一个下拉选项'))
          return
        }
        callback()
      },
      trigger: 'blur',
    },
  ],
}

function parseOptions(text: string): string[] {
  return text
    .split(/[,，\n]/)
    .map((item) => item.trim())
    .filter(Boolean)
}

async function loadFields() {
  loading.value = true
  try {
    fields.value = await fetchFoodFields()
  } catch (error) {
    ElMessage.error(error instanceof Error ? error.message : '加载自定义字段失败')
  } finally {
    loading.value = false
  }
}

function openCreate() {
  editingId.value = ''
  form.fieldName = ''
  form.fieldType = 'text'
  form.required = false
  form.optionsText = ''
  form.sortOrder = fields.value.length + 1
  dialogVisible.value = true
}

function openEdit(row: FoodField) {
  editingId.value = row.id
  form.fieldName = row.fieldName
  form.fieldType = row.fieldType
  form.required = row.required
  form.optionsText = row.options.join('\n')
  form.sortOrder = row.sortOrder
  dialogVisible.value = true
}

function handleTypeChange() {
  formRef.value?.clearValidate('optionsText')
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
    const payload = {
      fieldName: form.fieldName.trim(),
      fieldType: form.fieldType,
      required: form.required,
      options: form.fieldType === 'select' ? parseOptions(form.optionsText) : [],
      sortOrder: form.sortOrder,
    }
    if (editingId.value) {
      await updateFoodField(editingId.value, payload)
      ElMessage.success('修改成功')
    } else {
      await createFoodField(payload)
      ElMessage.success('新增成功')
    }
    dialogVisible.value = false
    await loadFields()
  } catch (error) {
    ElMessage.error(error instanceof Error ? error.message : '保存失败')
  } finally {
    saving.value = false
  }
}

async function handleStatusChange(row: FoodField) {
  try {
    await updateFoodFieldStatus(row.id, row.status)
    ElMessage.success(row.status === '0' ? '字段已启用' : '字段已关闭')
  } catch (error) {
    ElMessage.error(error instanceof Error ? error.message : '修改状态失败')
    await loadFields()
  }
}

async function handleDelete(row: FoodField) {
  try {
    await ElMessageBox.confirm(`确定删除字段「${row.fieldName}」吗？`, '提示', {
      type: 'warning',
      confirmButtonText: '删除',
      cancelButtonText: '取消',
    })
  } catch {
    return
  }
  try {
    await deleteFoodField(row.id)
    ElMessage.success('删除成功')
    await loadFields()
  } catch (error) {
    ElMessage.error(error instanceof Error ? error.message : '删除失败')
  }
}

function goBack() {
  router.push('/foodrecord/foods')
}

onMounted(loadFields)
</script>

<style scoped>
.card-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.field-tip {
  margin-bottom: 16px;
}

.full-width {
  width: 100%;
}

.sort-tip {
  margin-left: 10px;
  color: #909399;
  font-size: 12px;
}
</style>
