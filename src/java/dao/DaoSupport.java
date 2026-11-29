package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

abstract class DaoSupport {
    protected static Integer nullableInt(ResultSet result, int column) throws java.sql.SQLException {
        int value = result.getInt(column);
        return result.wasNull() ? null : value;
    }

    protected Connection conn;
    protected PreparedStatement ps;
    protected ResultSet rs;

    protected static java.sql.Date getCurrentDate() {
        return new java.sql.Date(System.currentTimeMillis());
    }
}
