'use client';

import { AppBar, Box, Toolbar, Typography } from '@mui/material';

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
      </Toolbar>
    </AppBar>
  );
}
