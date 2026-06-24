import { routes } from './routes';

export type WorkspaceType = 'platform' | 'tenant' | 'organization';

export type NavItem = {
  label: string;
  href: string;
  permission?: string;
};

export const platformNavigation: NavItem[] = [
  { label: 'Dashboard', href: routes.platform.dashboard },
  { label: 'Platform Profile', href: routes.platform.profile },
  { label: 'Users', href: routes.platform.users, permission: 'platform.users.read' },
  { label: 'Roles', href: routes.platform.roles, permission: 'iam.roles.read' },
  { label: 'Permissions', href: routes.platform.permissions, permission: 'iam.permissions.read' },
  { label: 'Tenants', href: routes.platform.tenants, permission: 'tenants.read' },
  { label: 'Tenant Types', href: routes.platform.tenantTypes },
  { label: 'Countries', href: routes.platform.countries },
  { label: 'Generic Statuses', href: routes.platform.genericStatuses },
  { label: 'Organization Types', href: routes.platform.organizationTypes },
  { label: 'Platform Features', href: routes.platform.platformFeatures },
  { label: 'Platform Plans', href: routes.platform.platformPlans },
  { label: 'Tenant Subscriptions', href: routes.platform.tenantSubscriptions },
];

export const tenantNavigation: NavItem[] = [
  { label: 'Dashboard', href: routes.tenant.dashboard },
  { label: 'Tenant Profile', href: routes.tenant.profile },
  { label: 'Organizations', href: routes.tenant.organizations },
  { label: 'Tenant Users', href: routes.tenant.users },
  { label: 'Public Site', href: routes.tenant.publicSite },
  { label: 'Site Pages', href: routes.tenant.sitePages },
  { label: 'Organization Features', href: routes.tenant.organizationFeatures },
  { label: 'Organization Plans', href: routes.tenant.organizationPlans },
  { label: 'Organization Subscriptions', href: routes.tenant.organizationSubscriptions },
];

export const organizationNavigation: NavItem[] = [
  { label: 'Dashboard', href: routes.organization.dashboard },
  { label: 'Organization Profile', href: routes.organization.profile },
  { label: 'Settings', href: routes.organization.settings },
  { label: 'Users', href: routes.organization.users },
];
