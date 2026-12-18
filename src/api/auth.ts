import http from './http'

export interface AuthUser {
  id: string
  username: string
}

export interface AuthResult {
  token: string
  user: AuthUser
}

export interface AuthPayload {
  username: string
  password: string
}

export async function login(payload: AuthPayload): Promise<AuthResult> {
  const { data } = await http.post<AuthResult>('/api/auth/login', payload)
  return data
}

export async function register(payload: AuthPayload): Promise<AuthResult> {
  const { data } = await http.post<AuthResult>('/api/auth/register', payload)
  return data
}

export async function fetchCurrentUser(): Promise<AuthUser> {
  const { data } = await http.get<AuthUser>('/api/auth/me')
  return data
}
