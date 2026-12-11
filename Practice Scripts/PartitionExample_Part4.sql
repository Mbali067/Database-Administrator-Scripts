USE BellvilleMarketDB;
GO

SELECT DISTINCT 
   p.partition_number AS [Partition],
   s.name,
   o.name,
   fg.name AS [Filegroup],
   p.Rows,
   p.index_id
FROM sys.partitions p
   INNER JOIN sys.allocation_units au ON au.container_id = p.hobt_id
   INNER JOIN sys.filegroups fg ON fg.data_space_id = au.data_space_id
   INNER JOIN sys.all_objects o ON o.object_id = p.object_id
   INNER JOIN sys.schemas s ON s.schema_id = o.schema_id
WHERE o.type = 'U'
--AND fg.name <> 'PRIMARY'
AND p.rows > 0
ORDER BY 
   o.name,
   fg.name,
   s.name



     