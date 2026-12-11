---Checking free space on the C: drive or disk in GB
SELECT DISTINCT
    vs.volume_mount_point AS Drive,
    vs.logical_volume_name AS Label,
    CAST(vs.total_bytes / 1073741824.0 AS DECIMAL(10,2)) AS Total_GB,
    CAST(vs.available_bytes / 1073741824.0 AS DECIMAL(10,2)) AS Free_GB,
    CAST(vs.available_bytes * 100.0 / vs.total_bytes AS DECIMAL(5,2)) AS Free_Percent
FROM sys.master_files AS mf
CROSS APPLY sys.dm_os_volume_stats(mf.database_id, mf.file_id) AS vs;

--checks all 
EXEC master..xp_fixeddrives;