SELECT 
    physical_memory_in_use_kb / 1024 AS physical_memory_in_use_mb,
    virtual_address_space_committed_kb / 1024 AS virtual_memory_committed_mb,
    memory_utilization_percentage,
    process_physical_memory_low,
    process_virtual_memory_low
FROM sys.dm_os_process_memory;
SELECT 
    object_name, 
    counter_name, 
    cntr_value AS counter_value
FROM sys.dm_os_performance_counters
WHERE counter_name IN (
    'Page life expectancy', 
    'Buffer cache hit ratio', 
    'Total Server Memory (KB)', 
    'Target Server Memory (KB)'
);
