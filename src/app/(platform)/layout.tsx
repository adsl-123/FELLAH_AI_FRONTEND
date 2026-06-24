import FellahWorkspaceLayout from '@/components/layout/FellahWorkspaceLayout';
import { platformNavigation } from '@/config/navigation';

export default function PlatformLayout({ children }: { children: React.ReactNode }) {
  return (
    <FellahWorkspaceLayout title="FELLAH Platform" navItems={platformNavigation}>
      {children}
    </FellahWorkspaceLayout>
  );
}
