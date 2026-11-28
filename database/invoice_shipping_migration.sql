-- Chạy một lần trên database ShoeStoreDBMS (SQL Server) trước khi deploy luồng đặt hàng mới.
-- Invoice cần thêm thông tin giao hàng mà Order.jsp thu thập.

IF COL_LENGTH('dbo.Invoice', 'receiverName') IS NULL
    ALTER TABLE dbo.Invoice ADD receiverName NVARCHAR(100) NULL;
GO

IF COL_LENGTH('dbo.Invoice', 'receiverPhone') IS NULL
    ALTER TABLE dbo.Invoice ADD receiverPhone NVARCHAR(20) NULL;
GO

IF COL_LENGTH('dbo.Invoice', 'receiverEmail') IS NULL
    ALTER TABLE dbo.Invoice ADD receiverEmail NVARCHAR(150) NULL;
GO

IF COL_LENGTH('dbo.Invoice', 'shippingAddress') IS NULL
    ALTER TABLE dbo.Invoice ADD shippingAddress NVARCHAR(255) NULL;
GO
