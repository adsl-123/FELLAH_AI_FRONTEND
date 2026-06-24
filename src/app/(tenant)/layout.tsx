import FellahWorkspaceLayout from '@/components/layout/FellahWorkspaceLayout';
import { tenantNavigation } from '@/config/navigation';

export default function TenantLayout({ children }: { children: React.ReactNode }) {
  return (
    <FellahWorkspaceLayout title="FELLAH Tenant" navItems={tenantNavigation}>
      {children}
    </FellahWorkspaceLayout>
  );
}
