---Top Wait Statistics---
SELECT TOP 20
    wait_type,
    wait_time_ms/1000.0 AS WaitSeconds,
    waiting_tasks_count
FROM sys.dm_os_wait_stats
ORDER BY wait_time_ms DESC;

---Memory usage---
SELECT
    physical_memory_kb/1024 AS PhysicalMemoryMB,
    committed_kb/1024 AS CommittedMemoryMB
FROM sys.dm_os_sys_info;

---CPU Pressure---
SELECT TOP 20
    session_id,
    cpu_time,
    total_elapsed_time,
    status
FROM sys.dm_exec_requests
ORDER BY cpu_time DESC;

