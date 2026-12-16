export interface FoodRecord {
  id: string
  /** 对应饮食的 id */
  foodId: string
  /** 饮食名称（下单时的快照） */
  foodName: string
  /** 金额（元） */
  amount: number
  /** 记录时间，ISO 字符串 */
  time: string
}

// ---------------------------------------------------------------------------
// 本地 mock 接口：使用 localStorage 模拟数据持久化。
// ---------------------------------------------------------------------------

const STORAGE_KEY = 'foodrecord.records'

export type RecordPayload = Omit<FoodRecord, 'id'>

// ---------------------------------------------------------------------------
// 以下为 mock 实现
// ---------------------------------------------------------------------------

function daysAgo(days: number, hour: number, minute: number): string {
  const date = new Date()
  date.setDate(date.getDate() - days)
  date.setHours(hour, minute, 0, 0)
  return date.toISOString()
}

const seedRecords: FoodRecord[] = [
  {
    id: 'record-1',
    foodId: 'food-1',
    foodName: '黄焖鸡米饭',
    amount: 26.5,
    time: daysAgo(0, 12, 30),
  },
  {
    id: 'record-2',
    foodId: 'food-2',
    foodName: '番茄炒蛋',
    amount: 12,
    time: daysAgo(0, 8, 10),
  },
  {
    id: 'record-3',
    foodId: 'food-3',
    foodName: '轻食沙拉',
    amount: 32.8,
    time: daysAgo(1, 19, 5),
  },
  {
    id: 'record-4',
    foodId: 'food-1',
    foodName: '黄焖鸡米饭',
    amount: 26.5,
    time: daysAgo(2, 12, 20),
  },
  {
    id: 'record-5',
    foodId: 'food-2',
    foodName: '番茄炒蛋',
    amount: 12,
    time: daysAgo(3, 18, 45),
  },
  {
    id: 'record-6',
    foodId: 'food-3',
    foodName: '轻食沙拉',
    amount: 32.8,
    time: daysAgo(4, 12, 5),
  },
]

function delay(ms = 300): Promise<void> {
  return new Promise((resolve) => {
    setTimeout(resolve, ms)
  })
}

function readRecords(): FoodRecord[] {
  const raw = localStorage.getItem(STORAGE_KEY)
  if (raw === null) {
    localStorage.setItem(STORAGE_KEY, JSON.stringify(seedRecords))
    return seedRecords.map((record) => ({ ...record }))
  }

  try {
    const parsed: unknown = JSON.parse(raw)
    return Array.isArray(parsed) ? (parsed as FoodRecord[]) : []
  } catch {
    return []
  }
}

export async function fetchRecords(): Promise<FoodRecord[]> {
  await delay()

  return readRecords().sort((a, b) => new Date(b.time).getTime() - new Date(a.time).getTime())
}

export async function fetchRecord(id: string): Promise<FoodRecord> {
  await delay()

  const record = readRecords().find((item) => item.id === id)
  if (!record) {
    throw new Error('饮食记录不存在')
  }
  return { ...record }
}

function writeRecords(records: FoodRecord[]): void {
  localStorage.setItem(STORAGE_KEY, JSON.stringify(records))
}

export async function createRecord(payload: RecordPayload): Promise<FoodRecord> {
  await delay()

  const record: FoodRecord = {
    id: crypto.randomUUID(),
    ...payload,
  }
  writeRecords([record, ...readRecords()])
  return { ...record }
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
