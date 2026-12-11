USE msdb
GO

EXEC sp_add_job
@job_name = N'CreateTable',
@enabled = 1,
@description = N'Creating a table',
@start_step_id = 1, 
@owner_login_name = N'sa';
GO 

EXEC sp_add_jobstep
@job_name = N'CreateTable',
@step_name = N'Demo-step_99',
@subsystem = N'Tsql',
@command = N'CREATE TABLE TestDB.dbo.TestTable_agent (id INT, name VARCHAR(25));',
@on_success_action = 1,
@on_fail_action = 2;
GO

EXEC sp_add_schedule
@schedule_name = N'TableCreationSchedule',
@freq_type = 1,
@freq_interval = 1,
@active_start_time = 155500;
GO

EXEC sp_attach_schedule
@job_name = N'CreateTable',
@schedule_name = N'TableCreationSchedule'
GO

EXEC sp_add_jobserver
@job_name = N'CreateTable',
@server_name = N'(LOCAL)'

EXEC sp_start_job 
@job_name = N'CreateTable'