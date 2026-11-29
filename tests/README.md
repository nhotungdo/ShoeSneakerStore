# Flow regression checks

Run from the project root in PowerShell with JDK 17+ and a local SQL Server:

```powershell
$env:DB_URL = 'jdbc:sqlserver://127.0.0.1:1433;databaseName=ShoeStoreFlowTest_Local;encrypt=false;trustServerCertificate=true;loginTimeout=2'
java -cp "lib/servlet-api.jar;web/WEB-INF/lib/*" tests/RunChecks.java
```

The runner compiles **all** production Java sources to a temporary directory.
The integration suite refuses to reuse an existing database and accepts only
database names beginning with `ShoeStoreFlowTest_`. It creates its own schema
and fixtures and drops that test database afterward, including on failure.
Use `DB_USER` / `DB_PASSWORD` if the local credentials differ from `DBContext` defaults.
The test account must be allowed to create/drop the isolated database.

Coverage: cart size migration (including repeat execution), quantity limits,
row ownership, stale quantity input, POST redirects, checkout totals and VAT,
transaction rollback, concurrent/repeated checkout, invoice permissions,
review purchase eligibility and HTML escaping, profile persistence/session
consistency, pagination, invoice date filtering, missing products, and JDBC
compatibility for nullable IDs. Servlet requests use lightweight proxies;
these checks do not exercise browser rendering or external email delivery.
