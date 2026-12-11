--CHECKDB -validate database consistency
USE msdb
GO
DBCC CHECKDB

--DBCC with 
USE Replication_Demo
GO 
DBCC CHECKDB

--CheckTable - Validate table consistency
USE msdb
GO
DBCC CHECKTABLE('sysjobs') WITH ALL_ERRORMSGS
GO

--Logspace-check logspace% usedfor each database
DBCC SQLPERF(logspace)