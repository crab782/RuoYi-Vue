import http from './http'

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

interface RecordRequestBody {
  date: string
  period: MealPeriod
  foodId: string
  amount: number
}

function toRequestBody(payload: RecordPayload): RecordRequestBody {
  return {
    date: payload.date,
    period: payload.period,
    foodId: payload.foodId,
    amount: payload.amount,
  }
}

export async function fetchRecords(): Promise<FoodRecord[]> {
  const { data } = await http.get<FoodRecord[]>('/api/records')
  return data
}

export async function fetchRecord(id: string): Promise<FoodRecord> {
  const { data } = await http.get<FoodRecord>(`/api/records/${encodeURIComponent(id)}`)
  return data
}

export async function createRecord(payload: RecordPayload): Promise<FoodRecord> {
  const { data } = await http.post<FoodRecord>('/api/records', toRequestBody(payload))
  return data
}

export async function createRecords(payloads: RecordPayload[]): Promise<FoodRecord[]> {
  const { data } = await http.post<FoodRecord[]>(
    '/api/records/batch',
    payloads.map(toRequestBody),
  )
  return data
}

export async function updateRecord(id: string, payload: RecordPayload): Promise<FoodRecord> {
  const { data } = await http.put<FoodRecord>(
    `/api/records/${encodeURIComponent(id)}`,
    toRequestBody(payload),
  )
  return data
}
