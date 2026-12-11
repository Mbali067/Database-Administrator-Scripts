USE [master]
GO

SELECT 
     SERVERPROPERTY('ComputrNamePhysicalNetBIOS') AS ServerName
     ,SERVERPROPERTY('Edition') AS Edition
     ,SERVERPROPERTY('InstanceName') AS SQLName
     ,SERVERPROPERTY('IsClustered') AS IsClustered
     ,SERVERPROPERTY('ProductVersion') AS Build 
     ,SERVERPROPERTY('ProductLevel') AS ProdLevel
GO