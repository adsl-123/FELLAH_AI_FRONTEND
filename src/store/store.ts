import { configureStore } from '@reduxjs/toolkit';
import CustomizerReducer from './customizer/CustomizerSlice';
import appReducer from './app/appSlice';
import authReducer from './auth/authSlice';
import uiReducer from './ui/uiSlice';

export const store = configureStore({
  reducer: {
    customizer: CustomizerReducer,
    app: appReducer,
    auth: authReducer,
    ui: uiReducer,
  },
});

export type RootState = ReturnType<typeof store.getState>;
export type AppState = RootState;
export type AppDispatch = typeof store.dispatch;
