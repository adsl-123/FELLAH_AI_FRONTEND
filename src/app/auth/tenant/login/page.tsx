import LoginForm from '@/components/auth/LoginForm';

export default function TenantLoginPage() {
  return (
    <LoginForm
      workspace="tenant"
      title="Connexion Tenant"
      description="AccÃ¨s rÃ©servÃ© aux administrateurs tenant FELLAH."
    />
  );
}
