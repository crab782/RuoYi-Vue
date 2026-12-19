/**
 * 生成唯一 id。
 * crypto.randomUUID 只在安全上下文（HTTPS / localhost）可用，
 * 通过局域网 IP + HTTP 访问时需要用降级方案。
 */
export function createId(prefix = 'id'): string {
  if (typeof globalThis.crypto?.randomUUID === 'function') {
    return globalThis.crypto.randomUUID()
  }

  return `${prefix}-${Date.now().toString(36)}-${Math.random().toString(36).slice(2, 10)}`
}
