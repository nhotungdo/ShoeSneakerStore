USE ShoeStoreDBMS;
GO
-- Preserve existing cart rows while allowing one row per product/size.
SET XACT_ABORT ON;
BEGIN TRANSACTION;
IF EXISTS (SELECT 1 FROM sys.key_constraints WHERE name = 'UQ_Cart_Account_Product'
           AND parent_object_id = OBJECT_ID('dbo.Cart'))
    ALTER TABLE dbo.Cart DROP CONSTRAINT UQ_Cart_Account_Product;
IF NOT EXISTS (SELECT 1 FROM sys.key_constraints WHERE name = 'UQ_Cart_Account_Product_Size'
               AND parent_object_id = OBJECT_ID('dbo.Cart'))
    ALTER TABLE dbo.Cart ADD CONSTRAINT UQ_Cart_Account_Product_Size UNIQUE(accountID, productID, size);
COMMIT;
GO
