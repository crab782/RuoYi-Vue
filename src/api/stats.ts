import http from './http'

export interface DailyCalories {
  /** 日期，YYYY-MM-DD */
  date: string
  /** 摄入热量（千卡） */
  calories: number
}

export async function fetchDailyCalories(
  startDate: string,
  endDate: string,
): Promise<DailyCalories[]> {
  const { data } = await http.get<DailyCalories[]>('/api/stats/daily-calories', {
    params: {
      startDate,
      endDate,
    },
  })
  return data
}
