import { formatDateKey } from '@/utils/format'

export interface DailyCalories {
  /** 日期，YYYY-MM-DD */
  date: string
  /** 摄入热量（千卡） */
  calories: number
}

// ---------------------------------------------------------------------------
// 本地 mock 接口：热量数据后续由后端提供，这里先按日期生成稳定的模拟数据。
// ---------------------------------------------------------------------------

function delay(ms = 300): Promise<void> {
  return new Promise((resolve) => {
    setTimeout(resolve, ms)
  })
}

/** 用日期字符串生成稳定的伪随机数，保证同一天每次查询结果一致 */
function hashDate(date: string): number {
  let hash = 0
  for (let i = 0; i < date.length; i += 1) {
    hash = (hash * 31 + date.charCodeAt(i)) % 100000
  }
  return hash
}

export async function fetchDailyCalories(
  startDate: string,
  endDate: string,
): Promise<DailyCalories[]> {
  await delay()

  const start = new Date(`${startDate}T00:00:00`)
  const end = new Date(`${endDate}T00:00:00`)
  if (Number.isNaN(start.getTime()) || Number.isNaN(end.getTime()) || start > end) {
    return []
  }

  const result: DailyCalories[] = []
  const cursor = new Date(start)

  while (cursor <= end && result.length < 366) {
    const date = formatDateKey(cursor)
    result.push({
      date,
      calories: 1500 + (hashDate(date) % 800),
    })
    cursor.setDate(cursor.getDate() + 1)
  }

  return result
}
