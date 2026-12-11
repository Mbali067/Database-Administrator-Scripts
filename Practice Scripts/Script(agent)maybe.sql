USE [msdb]
GO
/****** Object:  Operator [Production Operations Team] ******/ 

EXEC msdb.dbo.sp_add_operator @name=N'Production Operations Team',  

@enabled=1,  

@weekday_pager_start_time=90000,  

@weekday_pager_end_time=180000,  

@saturday_pager_start_time=90000,  

@saturday_pager_end_time=180000,  

@sunday_pager_start_time=90000,  

@sunday_pager_end_time=180000,  

@pager_days=0,  

@email_address=N'ITS-OperationsProductionMonitoringTeam@woolworths.co.za',  

@category_name=N'[Uncategorized]' 

GO 

 

/****** Object:  Operator [SQL Administration Team] ******/ 

EXEC msdb.dbo.sp_add_operator @name=N' SQL Server Administration Team',  

@enabled=1,  

@weekday_pager_start_time=90000,  

@weekday_pager_end_time=180000,  

@saturday_pager_start_time=90000,  

@saturday_pager_end_time=180000,  

@sunday_pager_start_time=90000,  

@sunday_pager_end_time=180000,  

@pager_days=0,  

@email_address=N'ITS-CloudServicesSQLDBATeam@woolworths.co.za',  

@category_name=N'[Uncategorized]' 

GO 