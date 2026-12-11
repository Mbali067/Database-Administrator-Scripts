USE [BellvilleMarketDB]
GO

/****** Object:  Table [dbo].[QuoteRequest]    Script Date: 2026/09/10 11:55:39 ******/

CREATE SCHEMA [staging]
GO

SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [staging].[QuoteRequest](
	[QuoteID] [int] IDENTITY(1,1) NOT NULL,
	[CustomerID] [int] NOT NULL,
	[RequestDate] [datetime] NOT NULL,
	[Status] [varchar](50) NOT NULL,
	[TotalEstimatedCost] [decimal](10, 2) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[QuoteID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [staging].[QuoteRequest] ADD  DEFAULT (getdate()) FOR [RequestDate]
GO

ALTER TABLE [staging].[QuoteRequest] ADD  DEFAULT ('Pending') FOR [Status]
GO

ALTER TABLE [staging].[QuoteRequest] ADD  DEFAULT ((0.00)) FOR [TotalEstimatedCost]
GO

ALTER TABLE [staging].[QuoteRequest]  WITH CHECK ADD FOREIGN KEY([CustomerID])
REFERENCES [dbo].[Customer] ([CustomerID])
GO

ALTER TABLE [staging].[QuoteRequest]  WITH CHECK ADD CHECK  (([Status]='Dispatched' OR [Status]='Accepted' OR [Status]='Costed' OR [Status]='Pending'))
GO

ALTER TABLE [staging].[QuoteRequest]  WITH CHECK ADD CHECK  (([TotalEstimatedCost]>=(0.00)))
GO

