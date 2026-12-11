--Use on any database you what to check--
----Database Size---
EXEC sp_spaceused;
---OR----
SELECT
    DB_NAME(database_id) AS DatabaseName,
    SUM(size)*8/1024 AS SizeMB
FROM sys.master_files
GROUP BY database_id;


--Transaction Log Usage--
DBCC SQLPERF(LOGSPACE);


--Open Transactions--
DBCC OPENTRAN;



--TempDB Usage---
SELECT
    SUM(user_object_reserved_page_count)*8/1024 AS UserObjectsMB,
    SUM(internal_object_reserved_page_count)*8/1024 AS InternalObjectsMB,
    SUM(version_store_reserved_page_count)*8/1024 AS VersionStoreMB
FROM sys.dm_db_file_space_usage;