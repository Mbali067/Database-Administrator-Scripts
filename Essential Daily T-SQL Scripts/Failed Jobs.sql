---Find Failed SQL Server Agent Jobs (Last 24 Hours)---

SELECT 
    j.name AS job_name,
    h.step_name,
    msdb.dbo.agent_datetime(h.run_date, h.run_time) AS run_datetime,
    h.message
FROM msdb.dbo.sysjobhistory h
INNER JOIN msdb.dbo.sysjobs j 
    ON h.job_id = j.job_id
WHERE h.run_status = 0 -- Failed
  AND msdb.dbo.agent_datetime(h.run_date, h.run_time) >= DATEADD(HOUR, -24, GETDATE())
ORDER BY run_datetime DESC;
