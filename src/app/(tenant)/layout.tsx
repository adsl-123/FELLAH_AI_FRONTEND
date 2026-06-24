import DashboardLayout from '../(DashboardLayout)/layout';

export default function TenantLayout({ children }: { children: React.ReactNode }) {
  return <DashboardLayout>{children}</DashboardLayout>;
}
