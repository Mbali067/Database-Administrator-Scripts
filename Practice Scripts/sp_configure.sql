--Check SQL Server Instance Properties by command
EXEC sp_configure

--Display all options
EXEC sp_configure 'show advanced options',1
RECONFIGURE 
GO 
EXEC sp_configure

--Example of using sp_configure to adjust Max Memory Setting to 1GB
EXEC sp_configure N'max server memory (MB)', N'512'
RECONFIGURE WITH OVERRIDE
GO
EXEC sp_configure 'max server memory'

--Example ofusingsp_confiure to enable Backup Compression setting
EXEC sp_configure 'backup compression',0
RECONFIGURE
GO
EXEC sp_configure 'backup compression'

