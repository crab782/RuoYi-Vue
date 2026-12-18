import http from './http'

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

export async function fetchFoods(query: FoodQuery = {}): Promise<Food[]> {
  const keyword = query.keyword?.trim() || undefined
  const { data } = await http.get<Food[]>('/api/foods', {
    params: {
      keyword,
      type: query.type || undefined,
    },
  })
  return data
}

export async function fetchFood(id: string): Promise<Food> {
  const { data } = await http.get<Food>(`/api/foods/${encodeURIComponent(id)}`)
  return data
}

export async function createFood(payload: FoodPayload): Promise<Food> {
  const { data } = await http.post<Food>('/api/foods', payload)
  return data
}

export async function updateFood(id: string, payload: FoodPayload): Promise<Food> {
  const { data } = await http.put<Food>(`/api/foods/${encodeURIComponent(id)}`, payload)
  return data
}
