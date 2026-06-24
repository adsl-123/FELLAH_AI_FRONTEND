'use client';

import { AppBar, Box, Toolbar, Typography } from '@mui/material';
import LogoutButton from '@/components/auth/LogoutButton';

type FellahTopbarProps = {
  title: string;
};

export default function FellahTopbar({ title }: FellahTopbarProps) {
  return (
    <AppBar position="fixed" sx={{ zIndex: 1201 }}>
      <Toolbar>
        <Typography variant="h6" noWrap fontWeight={700}>
          {title}
        </Typography>
        <Box sx={{ flexGrow: 1 }} />
        <LogoutButton />
      </Toolbar>
    </AppBar>
  );
}
