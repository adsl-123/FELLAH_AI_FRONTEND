# FELLAH FRONTEND AUTH SESSION â€” F2.2

Status: EXECUTED

## Added
- LoginForm shared component.
- Platform login page.
- Tenant login page.
- Organization login page.
- Redux auth session actions:
  - loginStart
  - loginSuccess
  - loginFailure
  - logoutSuccess
  - clearAuthError
- LogoutButton.
- Topbar logout action.
- AuthGuard placeholder.

## Backend contract expected
POST /auth/login
Payload:
{
  "email": "string",
  "password": "string",
  "workspace": "platform | tenant | organization"
}

Expected response:
{
  "user": {
    "id": "string",
    "email": "string",
    "fullName": "string",
    "permissions": ["string"],
    "roles": ["string"]
  },
  "accessToken": "string optional"
}

GET /auth/me
POST /auth/logout

## Validation
- npm run lint
- npm run build

## Next phase
F2.3 â€” API contract alignment with backend auth endpoints.
