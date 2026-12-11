USE BellvilleMarketDB;
GO

ALTER DATABASE BellvilleMarketDB ADD FILEGROUP [2026]
GO

ALTER DATABASE BellvilleMarketDB ADD FILEGROUP [2025]
GO

ALTER DATABASE BellvilleMarketDB ADD FILE
(
     NAME = 'QuoteRequest_2026',
     FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL17.SQLEXPRESS\MSSQL\DATA\BellvilleMarketDB_QuoteRequest_2026.ndf',
     SIZE = 3072KB ,
     FILEGROWTH = 65536KB
) TO FILEGROUP [2026]
GO

ALTER DATABASE BellvilleMarketDB ADD FILE
(
     NAME = 'QuoteRequest_2025',
     FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL17.SQLEXPRESS\MSSQL\DATA\BellvilleMarketDB_QuoteRequest_2025.ndf',
     SIZE = 3072KB ,
     FILEGROWTH = 65536KB
) TO FILEGROUP [2025]
GO