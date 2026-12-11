USE BellvilleMarketDB;
GO

IF NOT EXISTS (SELECT name FROM sys.partition_functions WHERE name = 'pnf_BellvilleMarketDB_RequestDate')
BEGIN
CREATE PARTITION FUNCTION [pnf_BellvilleMarketDB_RequestDate](DATETIME)
AS RANGE LEFT FOR VALUES
(
    N'2025-12-31 23:59:59',
    N'2026-12-31 23:59:59'
)
END
GO

IF NOT EXISTS (SELECT name FROM sys.partition_schemes WHERE name = 'ps_BellvilleMarketDB_RequestDate')
BEGIN
CREATE PARTITION SCHEME [ps_BellvilleMarketDB_RequestDate] AS PARTITION [pnf_BellvilleMarketDB_RequestDate]
TO
(
    [2025],
    [2026],
    [PRIMARY]
)
END