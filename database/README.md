# Database setup (SQL Server)

## Cart size migration

For an existing database, run `migrate_cart_sizes.sql` before deploying the cart fixes.
It preserves cart data and changes the unique key to `(accountID, productID, size)`.
New databases created with `create_database.sql` already use this key.

The Java code connects to SQL Server database `ShoeStoreDBMS`. The root README's MySQL references are outdated.

Run `create_database.sql` with SQL Server Management Studio, Azure Data Studio, or `sqlcmd -S localhost -E -i database/create_database.sql`. The script creates missing tables and stored procedures without deleting existing data. It includes the invoice detail and shipping fields from the two older migration scripts.

`DBContext.java` uses SQL Server Authentication with `sa` / `123`. Set `DB_URL` only when the server address differs from the local default. Example URL: `jdbc:sqlserver://127.0.0.1:1433;databaseName=ShoeStoreDBMS;encrypt=false;trustServerCertificate=true`.

For the local `SQLEXPRESS` instance, TCP must be enabled before the JDBC driver can connect. Run `database/enable_sqlexpress_tcp.ps1` once from an Administrator PowerShell window. The script enables TCP only on `127.0.0.1:1433`, restarts `SQLEXPRESS`, and tests the database connection. Restart Tomcat afterward.

This reconstruction creates the schema only. The repository has no original product or account data dump, so it cannot restore historical records or the README's advertised demo accounts.
