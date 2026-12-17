-- by sys

SELECT grantee, privilege, admin_option
FROM DBA_SYS_PRIVS
WHERE grantee IN ('MANAGER_ROLE', 'USER1', 'USER2')
ORDER BY grantee, privilege;

SELECT grantee, granted_role
FROM DBA_ROLE_PRIVS
WHERE grantee = 'MANAGER_USER';

SELECT grantee, grantor, table_name, privilege, grantable
FROM DBA_TAB_PRIVS
WHERE owner = 'USER1'
AND grantee IN ('USER2', 'MANAGER_USER')
ORDER BY grantee, table_name, privilege;
