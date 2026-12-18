import axios, { type AxiosError } from 'axios'
import { clearToken, getToken } from '@/utils/token'

interface ApiErrorBody {
  message?: string
}

const http = axios.create({
  baseURL: import.meta.env.VITE_API_BASE_URL ?? '',
  timeout: 15000,
  headers: {
    'Content-Type': 'application/json',
  },
})

http.interceptors.request.use((config) => {
  const token = getToken()
  if (token) {
    config.headers.Authorization = `Bearer ${token}`
  }
  return config
})

http.interceptors.response.use(
  (response) => response,
  (error: AxiosError<ApiErrorBody>) => {
    const requestUrl = error.config?.url ?? ''
    const isCredentialRequest =
      requestUrl.endsWith('/api/auth/login') || requestUrl.endsWith('/api/auth/register')

    if (error.response?.status === 401 && !isCredentialRequest) {
      clearToken()
      const currentPath = `${window.location.pathname}${window.location.search}`
      if (!currentPath.startsWith('/login') && !currentPath.startsWith('/register')) {
        window.location.replace(`/login?redirect=${encodeURIComponent(currentPath)}`)
      }
    }

    let message = error.response?.data?.message

    if (!message) {
      if (error.code === 'ECONNABORTED') {
        message = '请求超时，请稍后重试'
      } else if (!error.response) {
        message = '无法连接后端服务，请确认服务已启动'
      } else {
        message = `请求失败（${error.response.status}）`
      }
    }

    return Promise.reject(new Error(message))
  },
)

export default http
