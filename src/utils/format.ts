/** 格式化为「YYYY-MM-DD HH:mm」，24 小时制 */
export function formatDateTime(value: string | number | Date): string {
  const date = new Date(value)
  const pad = (num: number) => String(num).padStart(2, '0')

  return `${date.getFullYear()}-${pad(date.getMonth() + 1)}-${pad(date.getDate())} ${pad(
    date.getHours(),
  )}:${pad(date.getMinutes())}`
}

/** 金额保留两位小数 */
export function formatAmount(value: number): string {
  return value.toFixed(2)
}
