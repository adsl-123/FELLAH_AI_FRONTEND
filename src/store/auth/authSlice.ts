import { createSlice, PayloadAction } from '@reduxjs/toolkit';
import type { AuthUser, AuthWorkspace } from '@/lib/auth/auth.types';

type AuthState = {
  isAuthenticated: boolean;
  workspace: AuthWorkspace | null;
  user: AuthUser | null;
  loading: boolean;
  error: string | null;
};

const initialState: AuthState = {
  isAuthenticated: false,
  workspace: null,
  user: null,
  loading: false,
  error: null,
};

const authSlice = createSlice({
  name: 'auth',
  initialState,
  reducers: {
    loginStart(state) {
      state.loading = true;
      state.error = null;
    },
    loginSuccess(
      state,
      action: PayloadAction<{ user: AuthUser; workspace: AuthWorkspace }>
    ) {
      state.loading = false;
      state.error = null;
      state.isAuthenticated = true;
      state.user = action.payload.user;
      state.workspace = action.payload.workspace;
    },
    loginFailure(state, action: PayloadAction<string>) {
      state.loading = false;
      state.error = action.payload;
      state.isAuthenticated = false;
      state.user = null;
      state.workspace = null;
    },
    logoutSuccess(state) {
      state.isAuthenticated = false;
      state.workspace = null;
      state.user = null;
      state.loading = false;
      state.error = null;
    },
    clearAuthError(state) {
      state.error = null;
    },
  },
});

export const {
  loginStart,
  loginSuccess,
  loginFailure,
  logoutSuccess,
  clearAuthError,
} = authSlice.actions;

export default authSlice.reducer;
