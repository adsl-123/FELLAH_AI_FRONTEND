'use client';

import { Button } from '@mui/material';
import { useRouter } from 'next/navigation';
import { logout } from '@/lib/auth/auth.service';
import { logoutSuccess } from '@/store/auth/authSlice';
import { useDispatch } from '@/store/hooks';
import { routes } from '@/config/routes';

export default function LogoutButton() {
  const router = useRouter();
  const dispatch = useDispatch();

  async function handleLogout() {
    try {
      await logout();
    } catch {
      // Local logout must still happen if API is unavailable.
    }

    dispatch(logoutSuccess());
    router.push(routes.public.home);
  }

  return (
    <Button color="inherit" onClick={handleLogout}>
      Logout
    </Button>
  );
}
