'use client';

import { Box } from '@mui/material';
import type { NavItem } from '@/config/navigation';
import FellahTopbar from './FellahTopbar';
import FellahSidebar from './FellahSidebar';

type FellahWorkspaceLayoutProps = {
  title: string;
  navItems: NavItem[];
  children: React.ReactNode;
};

export default function FellahWorkspaceLayout({
  title,
  navItems,
  children,
}: FellahWorkspaceLayoutProps) {
  return (
    <Box sx={{ display: 'flex', minHeight: '100vh' }}>
      <FellahTopbar title={title} />
      <FellahSidebar navItems={navItems} />
      <Box
        component="main"
        sx={{
          flexGrow: 1,
          p: 4,
          pt: 12,
          bgcolor: 'background.default',
          minHeight: '100vh',
        }}
      >
        {children}
      </Box>
    </Box>
  );
}
