import request from '@/utils/request'

export type FoodType = 'takeout' | 'cooking'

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
}

export type FoodPayload = Omit<Food, 'id'>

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

// ---------------------------------------------------------------------------
// 后端接口：对应 com.ruoyi.foodrecord.controller.FoodController
// ---------------------------------------------------------------------------

interface BackendFood {
  id: number | string
  name: string
  type: FoodType
  price: number | string
  carbs: number | string
  fat: number | string
  protein: number | string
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
    data: payload,
  })
  return normalizeFood(res.data as BackendFood)
}

export async function updateFood(id: string, payload: FoodPayload): Promise<Food> {
  const res: any = await request({
    url: `/foodrecord/food/${id}`,
    method: 'put',
    data: payload,
  })
  return normalizeFood(res.data as BackendFood)
}
