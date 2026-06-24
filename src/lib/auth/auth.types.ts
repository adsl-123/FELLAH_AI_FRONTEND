export type AuthWorkspace = 'platform' | 'tenant' | 'organization';

export type LoginPayload = {
  email: string;
  password: string;
  workspace: AuthWorkspace;
};

export type AuthUser = {
  id: string;
  email: string;
  fullName?: string;
  permissions?: string[];
  roles?: string[];
};

export type LoginResponse = {
  user: AuthUser;
  accessToken?: string;
};
