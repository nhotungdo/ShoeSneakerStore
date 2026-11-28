package context;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;

public class DBContext {

    protected Connection connection;

    public DBContext() {
        try {
            Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
            String user = System.getenv("DB_USER") != null ? System.getenv("DB_USER") : "sa";
            String pass = System.getenv("DB_PASSWORD") != null ? System.getenv("DB_PASSWORD") : "123";

            String customUrl = System.getenv("DB_URL");
            String[] urls;
            if (customUrl != null && !customUrl.trim().isEmpty()) {
                urls = new String[]{customUrl};
            } else {
                urls = new String[]{
                    "jdbc:sqlserver://NHOTUNG\\SQLEXPRESS:1433;databaseName=ShoeStoreDBMS;encrypt=false;trustServerCertificate=true",
                    "jdbc:sqlserver://localhost:1433;databaseName=ShoeStoreDBMS;encrypt=false;trustServerCertificate=true",
                    "jdbc:sqlserver://127.0.0.1:1433;databaseName=ShoeStoreDBMS;encrypt=false;trustServerCertificate=true",
                    "jdbc:sqlserver://localhost\\SQLEXPRESS:1433;databaseName=ShoeStoreDBMS;encrypt=false;trustServerCertificate=true"
                };
            }

            for (String url : urls) {
                try {
                    DriverManager.setLoginTimeout(3);
                    connection = DriverManager.getConnection(url, user, pass);
                    if (connection != null && !connection.isClosed()) {
                        break;
                    }
                } catch (SQLException ignore) {
                    // Thu endpoint tiep theo
                }
            }
        } catch (ClassNotFoundException ex) {
            Logger.getLogger(DBContext.class.getName()).log(Level.SEVERE, "Khong tim thay driver SQL Server", ex);
        }
    }

    public Connection getConnection() {
        return connection;
    }

    public boolean isConnected() {
        try {
            return connection != null && !connection.isClosed();
        } catch (SQLException ex) {
            return false;
        }
    }

    public void closeConnection() {
        if (connection != null) {
            try {
                connection.close();
            } catch (SQLException ex) {
                Logger.getLogger(DBContext.class.getName()).log(Level.SEVERE, null, ex);
            }
        }
    }

    public static void main(String[] args) {
        DBContext dbContext = new DBContext();
        if (dbContext.isConnected()) {
            System.out.println("Ket noi co so du lieu thanh cong!");
        } else {
            System.out.println("Ket noi co so du lieu that bai.");
        }
        dbContext.closeConnection();
    }
}
