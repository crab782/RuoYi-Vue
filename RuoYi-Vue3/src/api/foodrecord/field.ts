import request from '@/utils/request'

export type FoodFieldType = 'text' | 'textarea' | 'number' | 'date' | 'select'
export type FoodFieldStatus = '0' | '1'

export interface FoodField {
  id: string
  fieldKey: string
  fieldName: string
  fieldType: FoodFieldType
  required: boolean
  options: string[]
  sortOrder: number
  status: FoodFieldStatus
}

export interface FoodFieldPayload {
  fieldName: string
  fieldType: FoodFieldType
  required: boolean
  options: string[]
  sortOrder: number
  status?: FoodFieldStatus
}

export const FOOD_FIELD_TYPE_OPTIONS: ReadonlyArray<{ label: string; value: FoodFieldType }> = [
  { label: '单行文本', value: 'text' },
  { label: '多行文本', value: 'textarea' },
  { label: '数字', value: 'number' },
  { label: '日期', value: 'date' },
  { label: '下拉选择', value: 'select' },
]

export function getFoodFieldTypeLabel(type: FoodFieldType | string): string {
  return FOOD_FIELD_TYPE_OPTIONS.find((item) => item.value === type)?.label ?? String(type)
}

interface BackendFoodField {
  id: number | string
  fieldKey: string
  fieldName: string
  fieldType: FoodFieldType
  required: number | boolean
  options?: string | null
  sortOrder: number | string
  status: FoodFieldStatus | string
}

function parseOptions(raw: string | null | undefined): string[] {
  if (!raw) {
    return []
  }
  return raw
    .split(/[,，\n]/)
    .map((item) => item.trim())
    .filter(Boolean)
}

function normalizeField(raw: BackendFoodField): FoodField {
  return {
    id: String(raw.id),
    fieldKey: String(raw.fieldKey ?? ''),
    fieldName: String(raw.fieldName ?? ''),
    fieldType: raw.fieldType === 'textarea' || raw.fieldType === 'number' || raw.fieldType === 'date' || raw.fieldType === 'select'
      ? raw.fieldType
      : 'text',
    required: raw.required === true || raw.required === 1,
    options: parseOptions(raw.options),
    sortOrder: Number(raw.sortOrder) || 0,
    status: String(raw.status) === '1' ? '1' : '0',
  }
}

function toBackendPayload(payload: FoodFieldPayload) {
  return {
    fieldName: payload.fieldName.trim(),
    fieldType: payload.fieldType,
    required: payload.required,
    options: payload.options.map((item) => item.trim()).filter(Boolean).join(','),
    sortOrder: payload.sortOrder,
    status: payload.status ?? '0',
  }
}

export async function fetchFoodFields(status?: FoodFieldStatus): Promise<FoodField[]> {
  const params: Record<string, string> = {}
  if (status) {
    params.status = status
  }
  const res: any = await request({
    url: '/foodrecord/field/list',
    method: 'get',
    params,
  })
  const list = Array.isArray(res.data) ? (res.data as BackendFoodField[]) : []
  return list.map(normalizeField)
}

export async function createFoodField(payload: FoodFieldPayload): Promise<FoodField> {
  const res: any = await request({
    url: '/foodrecord/field',
    method: 'post',
    data: toBackendPayload(payload),
  })
  return normalizeField(res.data as BackendFoodField)
}

export async function updateFoodField(id: string, payload: FoodFieldPayload): Promise<FoodField> {
  const res: any = await request({
    url: `/foodrecord/field/${id}`,
    method: 'put',
    data: toBackendPayload(payload),
  })
  return normalizeField(res.data as BackendFoodField)
}

export async function updateFoodFieldStatus(id: string, status: FoodFieldStatus): Promise<FoodField> {
  const res: any = await request({
    url: `/foodrecord/field/${id}/status/${status}`,
    method: 'put',
  })
  return normalizeField(res.data as BackendFoodField)
}

export async function deleteFoodField(id: string): Promise<void> {
  await request({
    url: `/foodrecord/field/${id}`,
    method: 'delete',
  })
}
