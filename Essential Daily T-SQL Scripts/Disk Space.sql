-----Check Disk Space & Data/Log File Growth----

SELECT 
    DB_NAME() AS database_name,
    name AS logical_name,
    type_desc,
    physical_name,
    CAST(size * 8.0 / 1024 AS DECIMAL(10,2)) AS total_size_mb,
    CAST(FILEPROPERTY(name, 'SpaceUsed') * 8.0 / 1024 AS DECIMAL(10,2)) AS used_space_mb,
    CAST((size - FILEPROPERTY(name, 'SpaceUsed')) * 8.0 / 1024 AS DECIMAL(10,2)) AS free_space_mb
FROM sys.database_files;
