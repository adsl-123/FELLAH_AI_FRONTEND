import { createSlice, PayloadAction } from '@reduxjs/toolkit';

type UiState = {
  loading: boolean;
  message: string | null;
};

const initialState: UiState = {
  loading: false,
  message: null,
};

const uiSlice = createSlice({
  name: 'ui',
  initialState,
  reducers: {
    setLoading(state, action: PayloadAction<boolean>) {
      state.loading = action.payload;
    },
    setMessage(state, action: PayloadAction<string | null>) {
      state.message = action.payload;
    },
  },
});

export const { setLoading, setMessage } = uiSlice.actions;
export default uiSlice.reducer;
