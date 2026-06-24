import FellahWorkspaceLayout from '@/components/layout/FellahWorkspaceLayout';

const navItems = [
  { label: 'Dashboard', href: '/organization/dashboard' },
  { label: 'Organization Profile', href: '/organization/profile' },
  { label: 'Settings', href: '/organization/settings' },
  { label: 'Users', href: '/organization/users' },
];

export default function OrganizationLayout({ children }: { children: React.ReactNode }) {
  return (
    <FellahWorkspaceLayout title="FELLAH Organization" navItems={navItems}>
      {children}
    </FellahWorkspaceLayout>
  );
}
