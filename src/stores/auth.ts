import { computed, ref } from 'vue'
import { defineStore } from 'pinia'
import {
  fetchCurrentUser,
  login as loginApi,
  register as registerApi,
  type AuthPayload,
  type AuthResult,
  type AuthUser,
} from '@/api/auth'
import { clearToken, getToken, setToken } from '@/utils/token'

export const useAuthStore = defineStore('auth', () => {
  const token = ref(getToken())
  const user = ref<AuthUser | null>(null)
  const loadingProfile = ref(false)

  const isLoggedIn = computed(() => token.value !== '')
  const username = computed(() => user.value?.username ?? '')

  function applyAuth(result: AuthResult) {
    token.value = result.token
    user.value = result.user
    setToken(result.token)
  }

  async function login(payload: AuthPayload): Promise<AuthResult> {
    const result = await loginApi(payload)
    applyAuth(result)
    return result
  }

  async function register(payload: AuthPayload): Promise<AuthResult> {
    const result = await registerApi(payload)
    applyAuth(result)
    return result
  }

  async function loadProfile(): Promise<AuthUser | null> {
    if (!token.value) {
      return null
    }

    loadingProfile.value = true
    try {
      user.value = await fetchCurrentUser()
      return user.value
    } finally {
      loadingProfile.value = false
    }
  }

  function logout() {
    token.value = ''
    user.value = null
    clearToken()
  }

  return {
    token,
    user,
    loadingProfile,
    isLoggedIn,
    username,
    login,
    register,
    loadProfile,
    logout,
  }
})
