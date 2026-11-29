-- SQL Server schema reconstructed from src/java/dao/DAO.java.
-- Safe for a fresh installation. Existing tables are left intact.
IF DB_ID(N'ShoeStoreDBMS') IS NULL CREATE DATABASE [ShoeStoreDBMS];
GO
USE [ShoeStoreDBMS];
GO
IF OBJECT_ID(N'dbo.Account', N'U') IS NULL
CREATE TABLE dbo.Account (
    uID int IDENTITY(1,1) PRIMARY KEY,
    [user] nvarchar(100) NOT NULL UNIQUE,
    pass nvarchar(255) NOT NULL,
    isSell int NOT NULL DEFAULT 0,
    isAdmin int NOT NULL DEFAULT 0,
    email nvarchar(150) NOT NULL
);
IF OBJECT_ID(N'dbo.Category', N'U') IS NULL
CREATE TABLE dbo.Category (cid int IDENTITY(1,1) PRIMARY KEY, cname nvarchar(100) NOT NULL);
IF OBJECT_ID(N'dbo.Product', N'U') IS NULL
CREATE TABLE dbo.Product (
    id int IDENTITY(1,1) PRIMARY KEY,
    [name] nvarchar(255) NOT NULL,
    [image] nvarchar(500) NULL,
    price float NOT NULL,
    title nvarchar(500) NULL,
    [description] nvarchar(max) NULL,
    cateID int NULL REFERENCES dbo.Category(cid),
    sell_ID int NULL REFERENCES dbo.Account(uID),
    model nvarchar(150) NULL,
    color nvarchar(100) NULL,
    delivery nvarchar(255) NULL,
    image2 nvarchar(500) NULL,
    image3 nvarchar(500) NULL,
    image4 nvarchar(500) NULL
);
IF OBJECT_ID(N'dbo.Supplier', N'U') IS NULL
CREATE TABLE dbo.Supplier (
    idSupplier int IDENTITY(1,1) PRIMARY KEY,
    nameSupplier nvarchar(200) NOT NULL,
    phoneSupplier nvarchar(30) NULL,
    emailSupplier nvarchar(150) NULL,
    addressSupplier nvarchar(255) NULL,
    cateID int NULL REFERENCES dbo.Category(cid)
);
IF OBJECT_ID(N'dbo.Cart', N'U') IS NULL
CREATE TABLE dbo.Cart (
    accountID int NOT NULL REFERENCES dbo.Account(uID),
    productID int NOT NULL REFERENCES dbo.Product(id),
    amount int NOT NULL CHECK (amount > 0),
    maCart int IDENTITY(1,1) PRIMARY KEY,
    size nvarchar(10) NULL,
    CONSTRAINT UQ_Cart_Account_Product_Size UNIQUE(accountID, productID, size)
);
IF OBJECT_ID(N'dbo.Invoice', N'U') IS NULL
CREATE TABLE dbo.Invoice (
    maHD int IDENTITY(1,1) PRIMARY KEY,
    accountID int NOT NULL REFERENCES dbo.Account(uID),
    total float NOT NULL,
    [date] date NOT NULL,
    receiverName nvarchar(100) NULL,
    receiverPhone nvarchar(20) NULL,
    receiverEmail nvarchar(150) NULL,
    shippingAddress nvarchar(255) NULL
);
IF OBJECT_ID(N'dbo.Review', N'U') IS NULL
CREATE TABLE dbo.Review (
    accountID int NOT NULL REFERENCES dbo.Account(uID),
    productID int NOT NULL REFERENCES dbo.Product(id),
    contentReview nvarchar(max) NOT NULL,
    dateReview date NOT NULL
);
IF OBJECT_ID(N'dbo.QuantitySold', N'U') IS NULL
CREATE TABLE dbo.QuantitySold (
    productID int NOT NULL PRIMARY KEY REFERENCES dbo.Product(id),
    quantity int NOT NULL DEFAULT 0
);
IF OBJECT_ID(N'dbo.TotalSalesSpending', N'U') IS NULL
CREATE TABLE dbo.TotalSalesSpending (
    userID int NOT NULL PRIMARY KEY REFERENCES dbo.Account(uID),
    TotalSpending float NOT NULL DEFAULT 0,
    TotalSales float NOT NULL DEFAULT 0
);
GO
-- Keep this table compatible with database/create_invoice_detail.sql.
IF OBJECT_ID(N'dbo.InvoiceDetail', N'U') IS NULL
CREATE TABLE dbo.InvoiceDetail (
    id int IDENTITY(1,1) PRIMARY KEY,
    maHD int NOT NULL REFERENCES dbo.Invoice(maHD) ON DELETE CASCADE,
    productID int NOT NULL REFERENCES dbo.Product(id),
    amount int NOT NULL,
    price float NOT NULL,
    size nvarchar(10) NULL
);
GO
CREATE OR ALTER PROCEDURE dbo.proc_UpdateTotalSpending @userID int, @amount float AS
BEGIN
    SET NOCOUNT ON;
    UPDATE dbo.TotalSalesSpending SET TotalSpending = TotalSpending + @amount WHERE userID = @userID;
    IF @@ROWCOUNT = 0 INSERT dbo.TotalSalesSpending(userID, TotalSpending, TotalSales) VALUES (@userID, @amount, 0);
END;
GO
CREATE OR ALTER PROCEDURE dbo.proc_UpdateTotalSales @userID int, @amount float AS
BEGIN
    SET NOCOUNT ON;
    UPDATE dbo.TotalSalesSpending SET TotalSales = TotalSales + @amount WHERE userID = @userID;
    IF @@ROWCOUNT = 0 INSERT dbo.TotalSalesSpending(userID, TotalSpending, TotalSales) VALUES (@userID, 0, @amount);
END;
GO
CREATE OR ALTER PROCEDURE dbo.proc_CapNhatSoLuongDaBan @productID int, @amount int AS
BEGIN
    SET NOCOUNT ON;
    UPDATE dbo.QuantitySold SET quantity = quantity + @amount WHERE productID = @productID;
    IF @@ROWCOUNT = 0 INSERT dbo.QuantitySold(productID, quantity) VALUES (@productID, @amount);
END;
GO

-- Run after creating the schema. Requires empty tables; demo data only.
USE [ShoeStoreDBMS];
GO
SET XACT_ABORT ON;
BEGIN TRY
BEGIN TRAN;
IF EXISTS (SELECT 1 FROM dbo.Account) OR EXISTS (SELECT 1 FROM dbo.Category) OR EXISTS (SELECT 1 FROM dbo.Product) OR EXISTS (SELECT 1 FROM dbo.Supplier)
    THROW 50001, 'Seed requires empty tables.', 1;
INSERT dbo.Account ([user],pass,isSell,isAdmin,email)
VALUES (N'admin',N'admin123',0,1,N'admin@example.com');
INSERT dbo.Account ([user],pass,isSell,isAdmin,email)
SELECT username,N'123456',seller,0,username+N'@example.com'
FROM (VALUES (N'seller01',1),(N'seller02',1),(N'seller03',1),(N'customer01',0),(N'customer02',0),(N'customer03',0),(N'customer04',0),(N'customer05',0),(N'customer06',0)) v(username,seller);
INSERT dbo.Category(cname) VALUES (N'Nike'),(N'Adidas'),(N'Converse'),(N'Vans'),(N'Puma'),(N'New Balance');
DECLARE @Products TABLE (n int PRIMARY KEY, brand nvarchar(100), seller nvarchar(100), model nvarchar(150), color nvarchar(100), price float, img nvarchar(100));
INSERT @Products VALUES
(1,N'Nike',N'seller01',N'Air Force 1',N'Trắng',2500000,N'nike-af1'),
(2,N'Nike',N'seller01',N'Air Jordan 1',N'Đỏ đen',3500000,N'nike-jordan1'),
(3,N'Nike',N'seller01',N'Air Max 270',N'Đen trắng',3200000,N'nike-airmax270'),
(4,N'Nike',N'seller01',N'Dunk Low',N'Đen trắng',2900000,N'nike-dunk'),
(5,N'Adidas',N'seller02',N'Ultraboost',N'Đen',3800000,N'adidas-ultraboost'),
(6,N'Adidas',N'seller02',N'Superstar',N'Trắng đen',2200000,N'adidas-superstar'),
(7,N'Adidas',N'seller02',N'Stan Smith',N'Trắng xanh',2100000,N'adidas-stansmith'),
(8,N'Adidas',N'seller02',N'Samba OG',N'Trắng đen',2800000,N'adidas-samba'),
(9,N'Converse',N'seller03',N'Chuck Taylor All Star',N'Đen',1500000,N'converse-allstar'),
(10,N'Converse',N'seller03',N'Chuck 70 High',N'Kem',1900000,N'converse-chuck70'),
(11,N'Converse',N'seller03',N'Run Star Hike',N'Trắng',2400000,N'converse-runstar'),
(12,N'Converse',N'seller03',N'One Star',N'Xanh navy',1700000,N'converse-onestar'),
(13,N'Vans',N'seller03',N'Old Skool',N'Đen trắng',1600000,N'vans-oldskool'),
(14,N'Vans',N'seller03',N'Authentic',N'Trắng',1300000,N'vans-authentic'),
(15,N'Vans',N'seller03',N'Sk8-Hi',N'Đen',1800000,N'vans-sk8hi'),
(16,N'Vans',N'seller03',N'Slip-On',N'Caro',1400000,N'vans-slipon'),
(17,N'Puma',N'seller02',N'RS-X',N'Trắng xanh',2300000,N'puma-rsx'),
(18,N'Puma',N'seller02',N'Suede Classic',N'Đen',1800000,N'puma-suede'),
(19,N'Puma',N'seller02',N'Future Rider',N'Đa màu',2100000,N'puma-rider'),
(20,N'Puma',N'seller02',N'Smash',N'Trắng',1500000,N'puma-smash'),
(21,N'New Balance',N'seller01',N'530',N'Trắng bạc',2600000,N'nb530'),
(22,N'New Balance',N'seller01',N'550',N'Trắng xanh',3000000,N'nb550'),
(23,N'New Balance',N'seller01',N'574',N'Xám',2200000,N'nb574'),
(24,N'New Balance',N'seller01',N'9060',N'Kem xám',4200000,N'nb9060');
INSERT dbo.Product ([name],[image],price,title,[description],cateID,sell_ID,model,color,delivery)
SELECT v.brand+N' '+v.model,N'images/products/'+v.img+N'.jpg',v.price,v.brand+N' '+v.model+N' '+v.color,N'Giày sneaker thời trang, dễ phối đồ.',c.cid,a.uID,v.model,v.color,N'Giao hàng 2-3 ngày'
FROM @Products v JOIN dbo.Category c ON c.cname=v.brand JOIN dbo.Account a ON a.[user]=v.seller;
DECLARE @Map TABLE(n int PRIMARY KEY,id int);
INSERT @Map SELECT v.n,p.id FROM @Products v JOIN dbo.Product p ON p.[name]=v.brand+N' '+v.model;
INSERT dbo.Supplier(nameSupplier,phoneSupplier,emailSupplier,addressSupplier,cateID)
SELECT N'Nhà cung cấp '+cname+N' Demo',NULL,REPLACE(LOWER(cname),N' ',N'')+N'@example.com',N'Hà Nội',cid FROM dbo.Category;
INSERT dbo.Cart(accountID,productID,amount,size)
SELECT a.uID,m.id,v.qty,v.size FROM (VALUES
                                         (N'customer01',1,1,N'42'),(N'customer01',5,2,N'41'),(N'customer02',3,1,N'40'),(N'customer02',8,1,N'42'),(N'customer03',9,2,N'39'),(N'customer04',13,1,N'41'),(N'customer05',17,1,N'43'),(N'customer06',21,1,N'42')) v(username,n,qty,size)
                                        JOIN dbo.Account a ON a.[user]=v.username JOIN @Map m ON m.n=v.n;
INSERT dbo.Invoice(accountID,total,[date],receiverName,receiverPhone,receiverEmail,shippingAddress)
SELECT a.uID,0,v.dt,v.receiver,NULL,a.email,N'Hà Nội' FROM (VALUES
                                                                (N'customer01','20261101',N'Nguyễn Văn Nam'),(N'customer02','20261105',N'Trần Văn Minh'),(N'customer03','20261110',N'Lê Thị Lan'),(N'customer04','20261115',N'Phạm Văn Hùng'),(N'customer05','20261120',N'Hoàng Thị Mai'),(N'customer06','20261125',N'Vũ Văn Thành')) v(username,dt,receiver) JOIN dbo.Account a ON a.[user]=v.username;
INSERT dbo.InvoiceDetail(maHD,productID,amount,price,size)
SELECT i.maHD,p.id,v.qty,p.price,v.size FROM (VALUES
                                                  (N'customer01',1,1,N'42'),(N'customer01',6,1,N'41'),(N'customer02',2,1,N'42'),(N'customer03',9,1,N'39'),(N'customer03',13,1,N'39'),(N'customer04',17,1,N'41'),(N'customer04',18,1,N'41'),(N'customer05',22,1,N'38'),(N'customer05',21,1,N'38'),(N'customer06',14,2,N'42')) v(username,n,qty,size)
                                                 JOIN dbo.Account a ON a.[user]=v.username JOIN dbo.Invoice i ON i.accountID=a.uID JOIN @Map m ON m.n=v.n JOIN dbo.Product p ON p.id=m.id;
UPDATE i SET total=(SELECT SUM(d.amount*d.price) FROM dbo.InvoiceDetail d WHERE d.maHD=i.maHD) FROM dbo.Invoice i;
INSERT dbo.Review(accountID,productID,contentReview,dateReview)
SELECT i.accountID,d.productID,N'Giày đẹp, chất lượng tốt, đúng kích thước.',DATEADD(day,3,i.[date]) FROM dbo.InvoiceDetail d JOIN dbo.Invoice i ON i.maHD=d.maHD;
INSERT dbo.QuantitySold(productID,quantity)
SELECT p.id,COALESCE(SUM(d.amount),0) FROM dbo.Product p LEFT JOIN dbo.InvoiceDetail d ON p.id=d.productID GROUP BY p.id;
INSERT dbo.TotalSalesSpending(userID,TotalSpending,TotalSales)
SELECT a.uID,COALESCE((SELECT SUM(i.total) FROM dbo.Invoice i WHERE i.accountID=a.uID),0),COALESCE((SELECT SUM(d.amount*d.price) FROM dbo.InvoiceDetail d JOIN dbo.Product p ON p.id=d.productID WHERE p.sell_ID=a.uID),0) FROM dbo.Account a;
COMMIT;
END TRY
BEGIN CATCH
IF @@TRANCOUNT > 0 ROLLBACK;
THROW;
END CATCH;
GO
SELECT COUNT(*) AS Products FROM dbo.Product;
SELECT COUNT(*) AS Invoices,SUM(total) AS Revenue FROM dbo.Invoice;
