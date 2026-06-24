'use client';

import Link from 'next/link';
import { Drawer, List, ListItemButton, ListItemText } from '@mui/material';
import type { NavItem } from '@/config/navigation';

const drawerWidth = 280;

type FellahSidebarProps = {
  navItems: NavItem[];
};

export default function FellahSidebar({ navItems }: FellahSidebarProps) {
  return (
    <Drawer
      variant="permanent"
      sx={{
        width: drawerWidth,
        flexShrink: 0,
        '& .MuiDrawer-paper': {
          width: drawerWidth,
          boxSizing: 'border-box',
          pt: 8,
        },
      }}
    >
      <List>
        {navItems.map((item) => (
          <ListItemButton key={item.href} component={Link} href={item.href}>
            <ListItemText primary={item.label} />
          </ListItemButton>
        ))}
      </List>
    </Drawer>
  );
}

export { drawerWidth };
