import { apiClient } from '@/lib/api/client';
import type { LoginPayload, LoginResponse } from './auth.types';

export async function login(payload: LoginPayload): Promise<LoginResponse> {
  const response = await apiClient.post<LoginResponse>('/auth/login', payload);
  return response.data;
}

export async function logout(): Promise<void> {
  await apiClient.post('/auth/logout');
}

export async function getCurrentUser(): Promise<LoginResponse['user']> {
  const response = await apiClient.get<LoginResponse['user']>('/auth/me');
  return response.data;
}
