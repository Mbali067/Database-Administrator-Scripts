
---Check Top Wait Stats (Since Last Restart)---
-----Identify the primary bottleneck slowing down your SQL Server instance:---

WITH Waits AS (
    SELECT 
        wait_type,
        wait_time_ms / 1000.0 AS wait_sec,
        waiting_tasks_count,
        100.0 * wait_time_ms / SUM(wait_time_ms) OVER() AS pct
    FROM sys.dm_os_wait_stats
    WHERE wait_type NOT IN (
        'CLR_SEMAPHORE', 'LAZYWRITER_SLEEP', 'RESOURCE_QUEUE', 'SLEEP_TASK',
        'SLEEP_SYSTEMTASK', 'SQLTRACE_BUFFER_FLUSH', 'WAITFOR', 'LOGMGR_QUEUE',
        'CHECKPOINT_QUEUE', 'REQUEST_FOR_DEADLOCK_SEARCH', 'XE_TIMER_EVENT',
        'BROKER_TO_FLUSH', 'BROKER_TASK_STOP', 'CLR_MANUAL_EVENT',
        'CLR_AUTO_EVENT', 'DISPATCHER_QUEUE_SEMAPHORE', 'FT_IFTS_SCHEDULER_IDLE_WAIT',
        'XE_DISPATCHER_WAIT', 'XE_DISPATCHER_JOIN', 'SQLTRACE_INCREMENTAL_FLUSH_SLEEP'
    )
)
SELECT TOP 10
    wait_type,
    CAST(wait_sec AS DECIMAL(12,2)) AS wait_seconds,
    waiting_tasks_count,
    CAST(pct AS DECIMAL(5,2)) AS percentage
FROM Waits
WHERE wait_sec > 0
ORDER BY wait_sec DESC;
