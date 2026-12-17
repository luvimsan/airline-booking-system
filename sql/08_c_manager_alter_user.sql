-- by manager_user
ALTER USER user2 IDENTIFIED BY User2_456;

ALTER USER user2 ACCOUNT LOCK;
ALTER USER user2 ACCOUNT UNLOCK;

SELECT username, sid, serial#
FROM v$session
WHERE sid = SYS_CONTEXT('USERENV','SID');
