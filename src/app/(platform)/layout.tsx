import FellahWorkspaceLayout from '@/components/layout/FellahWorkspaceLayout';

const navItems = [
  { label: 'Dashboard', href: '/platform/dashboard' },
  { label: 'Platform Profile', href: '/platform/profile' },
  { label: 'Users', href: '/platform/users' },
  { label: 'Roles', href: '/platform/roles' },
  { label: 'Permissions', href: '/platform/permissions' },
  { label: 'Tenants', href: '/platform/tenants' },
  { label: 'Tenant Types', href: '/platform/tenant-types' },
  { label: 'Countries', href: '/platform/countries' },
  { label: 'Generic Statuses', href: '/platform/generic-statuses' },
  { label: 'Organization Types', href: '/platform/organization-types' },
  { label: 'Platform Features', href: '/platform/platform-features' },
  { label: 'Platform Plans', href: '/platform/platform-plans' },
  { label: 'Tenant Subscriptions', href: '/platform/tenant-subscriptions' },
];

export default function PlatformLayout({ children }: { children: React.ReactNode }) {
  return (
    <FellahWorkspaceLayout title="FELLAH Platform" navItems={navItems}>
      {children}
    </FellahWorkspaceLayout>
  );
}
