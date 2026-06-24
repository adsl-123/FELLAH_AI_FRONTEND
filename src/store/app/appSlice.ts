import { createSlice, PayloadAction } from '@reduxjs/toolkit';

type AppState = {
  language: 'fr' | 'ar' | 'en';
  direction: 'ltr' | 'rtl';
  sidebarOpen: boolean;
};

const initialState: AppState = {
  language: 'fr',
  direction: 'ltr',
  sidebarOpen: true,
};

const appSlice = createSlice({
  name: 'app',
  initialState,
  reducers: {
    setLanguage(state, action: PayloadAction<AppState['language']>) {
      state.language = action.payload;
      state.direction = action.payload === 'ar' ? 'rtl' : 'ltr';
    },
    setSidebarOpen(state, action: PayloadAction<boolean>) {
      state.sidebarOpen = action.payload;
    },
  },
});

export const { setLanguage, setSidebarOpen } = appSlice.actions;
export default appSlice.reducer;
