import FellahWorkspaceLayout from '@/components/layout/FellahWorkspaceLayout';
import { organizationNavigation } from '@/config/navigation';

export default function OrganizationLayout({ children }: { children: React.ReactNode }) {
  return (
    <FellahWorkspaceLayout title="FELLAH Organization" navItems={organizationNavigation}>
      {children}
    </FellahWorkspaceLayout>
  );
}
