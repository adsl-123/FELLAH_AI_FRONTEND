import Link from 'next/link';
import { Box, Drawer, List, ListItemButton, ListItemText, AppBar, Toolbar, Typography } from '@mui/material';

type NavItem = {
  label: string;
  href: string;
};

type FellahWorkspaceLayoutProps = {
  title: string;
  navItems: NavItem[];
  children: React.ReactNode;
};

const drawerWidth = 280;

export default function FellahWorkspaceLayout({
  title,
  navItems,
  children,
}: FellahWorkspaceLayoutProps) {
  return (
    <Box sx={{ display: 'flex', minHeight: '100vh' }}>
      <AppBar
        position="fixed"
        sx={{
          zIndex: 1201,
        }}
      >
        <Toolbar>
          <Typography variant="h6" noWrap>
            {title}
          </Typography>
        </Toolbar>
      </AppBar>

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
