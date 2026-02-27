--Open Windows Command Prompt. and run 


pg_dump -U postgres -d ecommerce_db -F c -f C:\ecommerce_backup.dump

--It will ask for password.

--If successful → backup file created.

-- To Restore

pg_restore -U postgres -d ecommerce_db C:\ecommerce_backup.dump

-- Monitoring basics

SELECT * FROM pg_stat_activity;

SELECT datname, numbackends, xact_commit, xact_rollback
FROM pg_stat_database;

SELECT * FROM pg_locks;
