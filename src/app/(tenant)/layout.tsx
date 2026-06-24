import FellahWorkspaceLayout from '@/components/layout/FellahWorkspaceLayout';

const navItems = [
  { label: 'Dashboard', href: '/tenant/dashboard' },
  { label: 'Tenant Profile', href: '/tenant/profile' },
  { label: 'Organizations', href: '/tenant/organizations' },
  { label: 'Tenant Users', href: '/tenant/users' },
  { label: 'Public Site', href: '/tenant/public-site' },
  { label: 'Site Pages', href: '/tenant/site-pages' },
  { label: 'Organization Features', href: '/tenant/organization-features' },
  { label: 'Organization Plans', href: '/tenant/organization-plans' },
  { label: 'Organization Subscriptions', href: '/tenant/organization-subscriptions' },
];

export default function TenantLayout({ children }: { children: React.ReactNode }) {
  return (
    <FellahWorkspaceLayout title="FELLAH Tenant" navItems={navItems}>
      {children}
    </FellahWorkspaceLayout>
  );
}
