'use client';

import type { ReactNode } from 'react';
import { ThemeProvider } from '@mui/material/styles';
import CssBaseline from '@mui/material/CssBaseline';
import { AppRouterCacheProvider } from '@mui/material-nextjs/v14-appRouter';
import { StoreProvider } from '@/store/providers';
import { ThemeSettings } from '@/utils/theme/Theme';

type Props = {
  children: ReactNode;
};

function ThemeShell({ children }: Props) {
  const theme = ThemeSettings();

  return (
    <ThemeProvider theme={theme}>
      <CssBaseline />
      {children}
    </ThemeProvider>
  );
}

export default function RootLayoutClient({ children }: Props) {
  return (
    <AppRouterCacheProvider>
      <StoreProvider>
        <ThemeShell>{children}</ThemeShell>
      </StoreProvider>
    </AppRouterCacheProvider>
  );
}
