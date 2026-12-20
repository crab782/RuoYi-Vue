import request from '@/utils/request'

export type FoodType = 'takeout' | 'cooking'

export type CustomFieldValue = string | number | boolean | null | undefined
export type CustomFieldValues = Record<string, CustomFieldValue>

export interface Food {
  id: string
  name: string
  type: FoodType
  price: number
  /** 碳水（克） */
  carbs: number
  /** 脂肪（克） */
  fat: number
  /** 蛋白质（克） */
  protein: number
  /** 热量（千卡），由碳水/脂肪/蛋白质自动计算 */
  calories: number
  /** 自定义字段值 */
  customFields: CustomFieldValues
}

export type FoodPayload = Omit<Food, 'id' | 'calories' | 'customFields'> & {
  customFields?: CustomFieldValues
}

export interface FoodQuery {
  keyword?: string
  type?: FoodType | ''
}

export const FOOD_TYPE_OPTIONS: ReadonlyArray<{ label: string; value: FoodType }> = [
  { label: '外卖', value: 'takeout' },
  { label: '做饭', value: 'cooking' },
]

export function getFoodTypeLabel(type: FoodType): string {
  return FOOD_TYPE_OPTIONS.find((item) => item.value === type)?.label ?? type
}

export function getFoodTypeTagType(type: FoodType): 'warning' | 'success' {
  return type === 'takeout' ? 'warning' : 'success'
}

/** 按碳水 4 kcal/g、脂肪 9 kcal/g、蛋白质 4 kcal/g 计算热量（千卡） */
export function calculateCalories(carbs: number, fat: number, protein: number): number {
  const value = (Number(carbs) || 0) * 4 + (Number(fat) || 0) * 9 + (Number(protein) || 0) * 4
  return Math.round(value * 10) / 10
}

// ---------------------------------------------------------------------------
// 后端接口，对应 com.ruoyi.foodrecord.controller.FoodController
// ---------------------------------------------------------------------------

interface BackendFood {
  id: number | string
  name: string
  type: FoodType
  price: number | string
  carbs: number | string
  fat: number | string
  protein: number | string
  calories: number | string
  customData?: string | null
}

function parseCustomFields(raw: string | null | undefined): CustomFieldValues {
  if (!raw) {
    return {}
  }
  try {
    const parsed = JSON.parse(raw)
    if (parsed && typeof parsed === 'object' && !Array.isArray(parsed)) {
      return parsed as CustomFieldValues
    }
  } catch {
    // ignore invalid json
  }
  return {}
}

function normalizeFood(raw: BackendFood): Food {
  return {
    id: String(raw.id),
    name: String(raw.name ?? ''),
    type: raw.type === 'cooking' ? 'cooking' : 'takeout',
    price: Number(raw.price) || 0,
    carbs: Number(raw.carbs) || 0,
    fat: Number(raw.fat) || 0,
    protein: Number(raw.protein) || 0,
    calories: Number(raw.calories) || 0,
    customFields: parseCustomFields(raw.customData),
  }
}

function toBackendPayload(payload: FoodPayload) {
  return {
    name: payload.name,
    type: payload.type,
    price: payload.price,
    carbs: payload.carbs,
    fat: payload.fat,
    protein: payload.protein,
    customData: JSON.stringify(payload.customFields ?? {}),
  }
}

export async function fetchFoods(query: FoodQuery = {}): Promise<Food[]> {
  const params: Record<string, string> = {}
  const keyword = query.keyword?.trim()
  if (keyword) {
    params.keyword = keyword
  }
  if (query.type) {
    params.type = query.type
  }

  const res: any = await request({
    url: '/foodrecord/food/list',
    method: 'get',
    params,
  })
  const list = Array.isArray(res.data) ? (res.data as BackendFood[]) : []
  return list.map(normalizeFood)
}

export async function fetchFood(id: string): Promise<Food> {
  const res: any = await request({
    url: `/foodrecord/food/${id}`,
    method: 'get',
  })
  if (!res.data) {
    throw new Error(res.msg || '饮食记录不存在')
  }
  return normalizeFood(res.data as BackendFood)
}

export async function createFood(payload: FoodPayload): Promise<Food> {
  const res: any = await request({
    url: '/foodrecord/food',
    method: 'post',
    data: toBackendPayload(payload),
  })
  return normalizeFood(res.data as BackendFood)
}

export async function updateFood(id: string, payload: FoodPayload): Promise<Food> {
  const res: any = await request({
    url: `/foodrecord/food/${id}`,
    method: 'put',
    data: toBackendPayload(payload),
  })
  return normalizeFood(res.data as BackendFood)
}
