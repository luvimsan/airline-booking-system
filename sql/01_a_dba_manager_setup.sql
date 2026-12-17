-- by dba (sys)
CREATE ROLE manager_role;

GRANT CREATE SESSION, CREATE USER, ALTER USER, GRANT ANY PRIVILEGE TO manager_role;
GRANT SELECT ON sys.v_$session TO manager_role;

CREATE USER manager_user IDENTIFIED BY Manager_123;
GRANT manager_role TO manager_user;
