---Current running queries ---
SELECT
    r.session_id,
    r.start_time,
    r.status,
    r.cpu_time,
    r.total_elapsed_time/1000 AS Duration_Seconds,
    t.text
FROM sys.dm_exec_requests r
CROSS APPLY sys.dm_exec_sql_text(r.sql_handle) t
WHERE r.session_id > 50
ORDER BY r.total_elapsed_time DESC;

---Queries Consuming Most CPU---
SELECT TOP 20
    qs.execution_count,
    qs.total_worker_time/1000 AS CPU_ms,
    qs.total_elapsed_time/1000 AS Duration_ms,
    st.text
FROM sys.dm_exec_query_stats qs
CROSS APPLY sys.dm_exec_sql_text(qs.sql_handle) st
ORDER BY qs.total_worker_time DESC;

----Top Longest Queries from Cache----
SELECT TOP 20
    qs.execution_count,
    qs.max_elapsed_time/1000 AS MaxDuration_ms,
    qs.total_elapsed_time/1000 AS TotalDuration_ms,
    st.text
FROM sys.dm_exec_query_stats qs
CROSS APPLY sys.dm_exec_sql_text(qs.sql_handle) st
ORDER BY qs.max_elapsed_time DESC;