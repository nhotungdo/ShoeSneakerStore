-- Script tạo bảng InvoiceDetail để lưu từng mặt hàng trong đơn hàng (Invoice)
USE [ShoeStoreDBMS]
GO

IF OBJECT_ID('dbo.InvoiceDetail', 'U') IS NULL
BEGIN
    CREATE TABLE [dbo].[InvoiceDetail](
        [id] [int] IDENTITY(1,1) PRIMARY KEY NOT NULL,
        [maHD] [int] NOT NULL,
        [productID] [int] NOT NULL,
        [amount] [int] NOT NULL,
        [price] [float] NOT NULL,
        [size] [nvarchar](10) NULL,
        CONSTRAINT [FK_InvoiceDetail_Invoice] FOREIGN KEY([maHD]) REFERENCES [dbo].[Invoice] ([maHD]) ON DELETE CASCADE,
        CONSTRAINT [FK_InvoiceDetail_Product] FOREIGN KEY([productID]) REFERENCES [dbo].[Product] ([id])
    );
END
GO
