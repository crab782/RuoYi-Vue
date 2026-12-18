import axios, { type AxiosError } from 'axios'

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

http.interceptors.response.use(
  (response) => response,
  (error: AxiosError<ApiErrorBody>) => {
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
