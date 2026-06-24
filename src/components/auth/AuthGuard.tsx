'use client';

import { ReactNode } from 'react';
import { Alert } from '@mui/material';
import type { AuthWorkspace } from '@/lib/auth/auth.types';
import { useSelector } from '@/store/hooks';

type AuthGuardProps = {
  workspace: AuthWorkspace;
  children: ReactNode;
};

export default function AuthGuard({ workspace, children }: AuthGuardProps) {
  const auth = useSelector((state) => state.auth);

  if (!auth.isAuthenticated) {
    return (
      <Alert severity="warning">
        Session non initialisÃ©e. Le guard complet sera branchÃ© aprÃ¨s validation backend.
      </Alert>
    );
  }

  if (auth.workspace !== workspace) {
    return (
      <Alert severity="error">
        Espace non autorisÃ© pour cette session.
      </Alert>
    );
  }

  return <>{children}</>;
}
