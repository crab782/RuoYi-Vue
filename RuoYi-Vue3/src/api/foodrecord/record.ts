import { formatDateKey } from '@/utils/foodrecord/format'
import { createId } from '@/utils/foodrecord/id'

export type MealPeriod = 'breakfast' | 'lunch' | 'dinner' | 'lateNight'

export const MEAL_PERIOD_OPTIONS: ReadonlyArray<{ label: string; value: MealPeriod }> = [
  { label: '早餐', value: 'breakfast' },
  { label: '午餐', value: 'lunch' },
  { label: '晚餐', value: 'dinner' },
  { label: '夜宵', value: 'lateNight' },
]

const MEAL_PERIOD_ORDER: Record<MealPeriod, number> = {
  breakfast: 0,
  lunch: 1,
  dinner: 2,
  lateNight: 3,
}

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
// 本地 mock 接口：使用 localStorage 模拟数据持久化。
// ---------------------------------------------------------------------------

const STORAGE_KEY = 'foodrecord.records'

function isMealPeriod(value: unknown): value is MealPeriod {
  return MEAL_PERIOD_OPTIONS.some((item) => item.value === value)
}

function inferMealPeriod(hour: number): MealPeriod {
  if (hour < 10) {
    return 'breakfast'
  }
  if (hour < 15) {
    return 'lunch'
  }
  if (hour < 21) {
    return 'dinner'
  }
  return 'lateNight'
}

function daysAgoKey(days: number): string {
  const date = new Date()
  date.setDate(date.getDate() - days)
  return formatDateKey(date)
}

const seedRecords: FoodRecord[] = [
  {
    id: 'record-1',
    foodId: 'food-1',
    foodName: '黄焖鸡米饭',
    amount: 26.5,
    date: daysAgoKey(0),
    period: 'lunch',
  },
  {
    id: 'record-2',
    foodId: 'food-2',
    foodName: '番茄炒蛋',
    amount: 12,
    date: daysAgoKey(0),
    period: 'breakfast',
  },
  {
    id: 'record-3',
    foodId: 'food-3',
    foodName: '轻食沙拉',
    amount: 32.8,
    date: daysAgoKey(1),
    period: 'dinner',
  },
  {
    id: 'record-4',
    foodId: 'food-1',
    foodName: '黄焖鸡米饭',
    amount: 26.5,
    date: daysAgoKey(2),
    period: 'lunch',
  },
  {
    id: 'record-5',
    foodId: 'food-2',
    foodName: '番茄炒蛋',
    amount: 12,
    date: daysAgoKey(3),
    period: 'dinner',
  },
  {
    id: 'record-6',
    foodId: 'food-3',
    foodName: '轻食沙拉',
    amount: 32.8,
    date: daysAgoKey(4),
    period: 'lateNight',
  },
]

function delay(ms = 300): Promise<void> {
  return new Promise((resolve) => {
    setTimeout(resolve, ms)
  })
}

/** 兼容旧数据：旧记录使用 time 字段，这里转换为 date + period */
function normalizeRecord(raw: unknown): FoodRecord | null {
  if (typeof raw !== 'object' || raw === null) {
    return null
  }

  const item = raw as Record<string, unknown>
  const legacyTime = typeof item.time === 'string' ? new Date(item.time) : null
  const hasValidLegacyTime = legacyTime !== null && !Number.isNaN(legacyTime.getTime())

  return {
    id: typeof item.id === 'string' && item.id !== '' ? item.id : createId('record'),
    foodId: typeof item.foodId === 'string' ? item.foodId : '',
    foodName: typeof item.foodName === 'string' ? item.foodName : '',
    amount: Number(item.amount) || 0,
    date:
      typeof item.date === 'string'
        ? item.date
        : hasValidLegacyTime
          ? formatDateKey(legacyTime)
          : formatDateKey(new Date()),
    period: isMealPeriod(item.period)
      ? item.period
      : hasValidLegacyTime
        ? inferMealPeriod(legacyTime.getHours())
        : 'lunch',
  }
}

function readRecords(): FoodRecord[] {
  const raw = localStorage.getItem(STORAGE_KEY)
  if (raw === null) {
    localStorage.setItem(STORAGE_KEY, JSON.stringify(seedRecords))
    return seedRecords.map((record) => ({ ...record }))
  }

  try {
    const parsed: unknown = JSON.parse(raw)
    if (!Array.isArray(parsed)) {
      return []
    }
    return parsed
      .map((item) => normalizeRecord(item))
      .filter((item): item is FoodRecord => item !== null)
  } catch {
    return []
  }
}

function writeRecords(records: FoodRecord[]): void {
  localStorage.setItem(STORAGE_KEY, JSON.stringify(records))
}

function sortRecords(records: FoodRecord[]): FoodRecord[] {
  return records.sort((a, b) => {
    if (a.date !== b.date) {
      return a.date < b.date ? 1 : -1
    }
    return MEAL_PERIOD_ORDER[a.period] - MEAL_PERIOD_ORDER[b.period]
  })
}

export async function fetchRecords(): Promise<FoodRecord[]> {
  await delay()
  return sortRecords(readRecords())
}

export async function fetchRecord(id: string): Promise<FoodRecord> {
  await delay()

  const record = readRecords().find((item) => item.id === id)
  if (!record) {
    throw new Error('饮食记录不存在')
  }
  return { ...record }
}

export async function createRecord(payload: RecordPayload): Promise<FoodRecord> {
  await delay()

  const record: FoodRecord = {
    id: createId('record'),
    ...payload,
  }
  writeRecords([record, ...readRecords()])
  return { ...record }
}

export async function createRecords(payloads: RecordPayload[]): Promise<FoodRecord[]> {
  await delay()

  const records: FoodRecord[] = payloads.map((payload) => ({
    id: createId('record'),
    ...payload,
  }))
  writeRecords([...records, ...readRecords()])
  return records.map((record) => ({ ...record }))
}

export async function updateRecord(id: string, payload: RecordPayload): Promise<FoodRecord> {
  await delay()

  const records = readRecords()
  const index = records.findIndex((item) => item.id === id)
  if (index === -1) {
    throw new Error('饮食记录不存在')
  }

  const updated: FoodRecord = { id, ...payload }
  records[index] = updated
  writeRecords(records)
  return { ...updated }
}
