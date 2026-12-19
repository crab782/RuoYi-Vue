import { createId } from '@/utils/foodrecord/id'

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
// 以下为本地 mock 接口：使用 localStorage 模拟数据持久化，后续接真实后端时
// 只需替换这些函数的实现，页面无需改动。
// ---------------------------------------------------------------------------

const STORAGE_KEY = 'foodrecord.foods'

const seedFoods: Food[] = [
  { id: 'food-1', name: '黄焖鸡米饭', type: 'takeout', price: 26.5, carbs: 65.2, fat: 18.5, protein: 28.3 },
  { id: 'food-2', name: '番茄炒蛋', type: 'cooking', price: 12, carbs: 12.4, fat: 10.8, protein: 14.2 },
  { id: 'food-3', name: '轻食沙拉', type: 'takeout', price: 32.8, carbs: 18.6, fat: 6.4, protein: 21.5 },
]

function delay(ms = 300): Promise<void> {
  return new Promise((resolve) => {
    setTimeout(resolve, ms)
  })
}

function readFoods(): Food[] {
  const raw = localStorage.getItem(STORAGE_KEY)
  if (raw === null) {
    localStorage.setItem(STORAGE_KEY, JSON.stringify(seedFoods))
    return seedFoods.map((food) => ({ ...food }))
  }

  try {
    const parsed: unknown = JSON.parse(raw)
    if (!Array.isArray(parsed)) {
      return []
    }
    // 兼容旧数据：缺少营养字段时补 0
    return (parsed as Food[]).map((food) => ({
      ...food,
      carbs: Number(food.carbs) || 0,
      fat: Number(food.fat) || 0,
      protein: Number(food.protein) || 0,
    }))
  } catch {
    return []
  }
}

function writeFoods(foods: Food[]): void {
  localStorage.setItem(STORAGE_KEY, JSON.stringify(foods))
}

export async function fetchFoods(query: FoodQuery = {}): Promise<Food[]> {
  await delay()

  const keyword = query.keyword?.trim().toLowerCase() ?? ''

  return readFoods().filter((food) => {
    const matchKeyword = keyword === '' || food.name.toLowerCase().includes(keyword)
    const matchType = !query.type || food.type === query.type
    return matchKeyword && matchType
  })
}

export async function fetchFood(id: string): Promise<Food> {
  await delay()

  const food = readFoods().find((item) => item.id === id)
  if (!food) {
    throw new Error('饮食记录不存在')
  }
  return { ...food }
}

export async function createFood(payload: FoodPayload): Promise<Food> {
  await delay()

  const food: Food = {
    id: createId('food'),
    ...payload,
  }
  writeFoods([food, ...readFoods()])
  return { ...food }
}

export async function updateFood(id: string, payload: FoodPayload): Promise<Food> {
  await delay()

  const foods = readFoods()
  const index = foods.findIndex((item) => item.id === id)
  if (index === -1) {
    throw new Error('饮食记录不存在')
  }

  const updated: Food = { id, ...payload }
  foods[index] = updated
  writeFoods(foods)
  return { ...updated }
}
