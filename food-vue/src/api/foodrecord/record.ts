import request from '@/utils/request'

export type MealPeriod = 'breakfast' | 'lunch' | 'dinner' | 'lateNight'

export const MEAL_PERIOD_OPTIONS: ReadonlyArray<{ label: string; value: MealPeriod }> = [
  { label: '早餐', value: 'breakfast' },
  { label: '午餐', value: 'lunch' },
  { label: '晚餐', value: 'dinner' },
  { label: '夜宵', value: 'lateNight' },
]

export function getMealPeriodLabel(period: MealPeriod): string {
  return MEAL_PERIOD_OPTIONS.find((item) => item.value === period)?.label ?? period
}

export interface FoodRecord {
  id: string
  /** 对应饮食的 id */
  foodId: string
  /** 饮食名称（下单时的快照） */
  foodName: string
  /** 金额（元） */
  amount: number
  /** 日期，YYYY-MM-DD */
  date: string
  /** 时间段 */
  period: MealPeriod
}

export type RecordPayload = Omit<FoodRecord, 'id'>

// ---------------------------------------------------------------------------
// 后端接口：对应 com.ruoyi.foodrecord.controller.FoodRecordController
// ---------------------------------------------------------------------------

interface BackendFoodRecord {
  id: number | string
  foodId: number | string
  foodName: string
  amount: number | string
  date: string
  period: MealPeriod
}

function isMealPeriod(value: unknown): value is MealPeriod {
  return MEAL_PERIOD_OPTIONS.some((item) => item.value === value)
}

function normalizeRecord(raw: BackendFoodRecord): FoodRecord {
  return {
    id: String(raw.id),
    foodId: String(raw.foodId ?? ''),
    foodName: String(raw.foodName ?? ''),
    amount: Number(raw.amount) || 0,
    date: String(raw.date ?? ''),
    period: isMealPeriod(raw.period) ? raw.period : 'lunch',
  }
}

function toBackendPayload(payload: RecordPayload) {
  return {
    foodId: Number(payload.foodId),
    foodName: payload.foodName,
    amount: payload.amount,
    date: payload.date,
    period: payload.period,
  }
}

export async function fetchRecords(): Promise<FoodRecord[]> {
  const res: any = await request({
    url: '/foodrecord/record/list',
    method: 'get',
  })
  const list = Array.isArray(res.data) ? (res.data as BackendFoodRecord[]) : []
  return list.map(normalizeRecord)
}

export async function fetchRecord(id: string): Promise<FoodRecord> {
  const res: any = await request({
    url: `/foodrecord/record/${id}`,
    method: 'get',
  })
  if (!res.data) {
    throw new Error(res.msg || '饮食记录不存在')
  }
  return normalizeRecord(res.data as BackendFoodRecord)
}

export async function createRecord(payload: RecordPayload): Promise<FoodRecord> {
  const res: any = await request({
    url: '/foodrecord/record',
    method: 'post',
    data: toBackendPayload(payload),
  })
  return normalizeRecord(res.data as BackendFoodRecord)
}

export async function createRecords(payloads: RecordPayload[]): Promise<FoodRecord[]> {
  const res: any = await request({
    url: '/foodrecord/record/batch',
    method: 'post',
    data: payloads.map(toBackendPayload),
  })
  const list = Array.isArray(res.data) ? (res.data as BackendFoodRecord[]) : []
  return list.map(normalizeRecord)
}

export async function updateRecord(id: string, payload: RecordPayload): Promise<FoodRecord> {
  const res: any = await request({
    url: `/foodrecord/record/${id}`,
    method: 'put',
    data: toBackendPayload(payload),
  })
  return normalizeRecord(res.data as BackendFoodRecord)
}
