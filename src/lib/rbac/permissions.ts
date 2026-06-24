export function hasPermission(
  userPermissions: string[] | undefined,
  requiredPermission?: string
): boolean {
  if (!requiredPermission) {
    return true;
  }

  if (!userPermissions || userPermissions.length === 0) {
    return false;
  }

  return userPermissions.includes(requiredPermission);
}
