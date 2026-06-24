$ErrorActionPreference = "Stop"

Write-Host "=== FELLAH FRONTEND REFOUNDATION F1.8 FIX ===" -ForegroundColor Green

$docs = "docs\frontend-foundation"

@"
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
"@ | Out-File ".\src\store\store.ts" -Encoding utf8

@"
# FELLAH FRONTEND REFOUNDATION F1.8 FIX REPORT

Status: EXECUTED

## Fix
- Added RootState export to src/store/store.ts.
- Preserved AppState alias for compatibility.
"@ | Out-File "$docs\FELLAH_FRONTEND_REFOUNDATION_F1_8_FIX_REPORT.md" -Encoding utf8

Write-Host "Running build gate..."
npm run build

if ($LASTEXITCODE -ne 0) {
  throw "Build failed. Commit aborted."
}

Write-Host "Committing accumulated F1 fixes..."
git add .
git commit -m "fix(frontend): align Redux store types after refoundation"

Write-Host "=== F1.8 DONE ===" -ForegroundColor Green