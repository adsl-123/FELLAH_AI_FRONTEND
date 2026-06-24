import { createSlice, PayloadAction } from '@reduxjs/toolkit';

type WorkspaceType = 'platform' | 'tenant' | 'organization' | null;

type AuthState = {
  isAuthenticated: boolean;
  workspaceType: WorkspaceType;
  user: unknown | null;
};

const initialState: AuthState = {
  isAuthenticated: false,
  workspaceType: null,
  user: null,
};

const authSlice = createSlice({
  name: 'auth',
  initialState,
  reducers: {
    setAuthenticated(state, action: PayloadAction<boolean>) {
      state.isAuthenticated = action.payload;
    },
    setWorkspaceType(state, action: PayloadAction<WorkspaceType>) {
      state.workspaceType = action.payload;
    },
    setUser(state, action: PayloadAction<unknown | null>) {
      state.user = action.payload;
    },
    logout(state) {
      state.isAuthenticated = false;
      state.workspaceType = null;
      state.user = null;
    },
  },
});

export const { setAuthenticated, setWorkspaceType, setUser, logout } = authSlice.actions;
export default authSlice.reducer;
