BEGIN
   FOR s IN (SELECT sid, serial# FROM v$session
             WHERE username IN ('MANAGER_USER','USER1','USER2')) LOOP
      EXECUTE IMMEDIATE 'ALTER SYSTEM KILL SESSION ''' || s.sid || ',' || s.serial# || ''' IMMEDIATE';
   END LOOP;

   FOR u IN (SELECT column_value AS name FROM TABLE(sys.odcivarchar2list('USER1','USER2','MANAGER_USER'))) LOOP
      BEGIN
         EXECUTE IMMEDIATE 'DROP USER ' || u.name || ' CASCADE';
      EXCEPTION
         WHEN OTHERS THEN
            IF SQLCODE != -1918 THEN RAISE; END IF;
      END;
   END LOOP;

   BEGIN
      EXECUTE IMMEDIATE 'DROP ROLE manager_role';
   EXCEPTION
      WHEN OTHERS THEN
         IF SQLCODE != -1919 THEN RAISE; END IF;
   END;
END;
/