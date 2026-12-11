---Failed SQL Agent Jobs (Last 24 Hours)---
SELECT
    j.name AS JobName,
    h.run_date,
    h.run_time,
    h.step_name,
    h.message
FROM msdb.dbo.sysjobs j
INNER JOIN msdb.dbo.sysjobhistory h
    ON j.job_id = h.job_id
WHERE h.run_status = 0
  AND h.run_date >= CONVERT(VARCHAR(8), DATEADD(DAY,-1,GETDATE()),112)
ORDER BY h.run_date DESC, h.run_time DESC;


---Failed Jobs with Last Failure Date/Time---
SELECT
    j.name AS JobName,
    msdb.dbo.agent_datetime(h.run_date,h.run_time) AS FailureDateTime,
    h.step_name,
    h.message
FROM msdb.dbo.sysjobs j
INNER JOIN msdb.dbo.sysjobhistory h
    ON j.job_id = h.job_id
WHERE h.run_status = 0
ORDER BY FailureDateTime DESC;


---Jobs Currently Running---
SELECT
    j.name AS JobName,
    ja.start_execution_date,
    DATEDIFF(MINUTE, ja.start_execution_date, GETDATE()) AS RunningMinutes
FROM msdb.dbo.sysjobactivity ja
INNER JOIN msdb.dbo.sysjobs j
    ON ja.job_id = j.job_id
WHERE ja.start_execution_date IS NOT NULL
  AND ja.stop_execution_date IS NULL;


---Disabled SQL Agent Jobs---
---Enabled=1 means not disabled. enbaled=0 means disabled---
SELECT
    name,
    enabled
FROM msdb.dbo.sysjobs
WHERE enabled = 0;

---Jobs Not Executed Recently---
SELECT
    j.name,
    MAX(msdb.dbo.agent_datetime(h.run_date,h.run_time)) AS LastRun
FROM msdb.dbo.sysjobs j
LEFT JOIN msdb.dbo.sysjobhistory h
    ON j.job_id = h.job_id
    AND h.step_id = 0
GROUP BY j.name
ORDER BY LastRun ASC;


---Backup Jobs Failed---
SELECT
    j.name,
    msdb.dbo.agent_datetime(h.run_date,h.run_time) AS FailureTime,
    h.message
FROM msdb.dbo.sysjobs j
INNER JOIN msdb.dbo.sysjobhistory h
    ON j.job_id = h.job_id
WHERE h.run_status = 0
  AND j.name LIKE '%Backup%'
ORDER BY FailureTime DESC;