package dao;

/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */


import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import context.DBContext;
import entity.Account;
import entity.Cart;
import entity.Category;
import entity.Invoice;
import entity.InvoiceDetail;
import entity.Product;
import entity.ProductWithCategory;
import entity.QuantitySold;
import entity.Review;
import entity.Supplier;
import entity.TotalSalesSpending;

public class AccountDAO extends DaoSupport {

    public void saveProfile(String username, String password, String email, int accountID) throws SQLException {
        try (Connection c = new DBContext().getConnection()) {
            if (c == null) throw new SQLException("Khong the ket noi co so du lieu");
            try (PreparedStatement p = c.prepareStatement("update Account set [user]=?, pass=?, email=? where uID=?")) {
                p.setString(1, username);
                p.setString(2, password);
                p.setString(3, email);
                p.setInt(4, accountID);
                if (p.executeUpdate() != 1) throw new SQLException("Tai khoan khong ton tai");
            }
        }
    }

    public List<Account> getAllAccount() {
        List<Account> list = new ArrayList<>();
        String query = "select * from Account";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new Account(rs.getInt(1),
                        rs.getString(2),
                        rs.getString(3),
                        rs.getInt(4),
                        rs.getInt(5),
                        rs.getString(6)));
            }
        } catch (Exception e) {
        }
        return list;
    }

    public int checkAccountAdmin(int userID) {

        String query = "select isAdmin from Account where [uID]=?";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            ps.setInt(1, userID);

            rs = ps.executeQuery();
            while (rs.next()) {
                return rs.getInt(1);
            }
        } catch (Exception e) {

        }
        return 0;
    }

    public Account login(String user, String pass) {
        String query = "SELECT * FROM Account WHERE [user] = ? AND pass = ?";
        try (Connection conn = new DBContext().getConnection(); PreparedStatement ps = conn.prepareStatement(query)) {

            ps.setString(1, user);
            ps.setString(2, pass);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new Account(
                            rs.getInt(1),
                            rs.getString(2),
                            rs.getString(3),
                            rs.getInt(4),
                            rs.getInt(5),
                            rs.getString(6)
                    );
                }
            }
        } catch (Exception e) {
            e.printStackTrace(); // In ra lỗi để debug
        }
        return null; // Trả về null nếu không tìm thấy tài khoản
    }

    public Account checkAccountExist(String user) {
        String query = "select * from Account\n"
                + "where [user] = ?\n";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            ps.setString(1, user);
            rs = ps.executeQuery();
            while (rs.next()) {
                return new Account(rs.getInt(1),
                        rs.getString(2),
                        rs.getString(3),
                        rs.getInt(4),
                        rs.getInt(5),
                        rs.getString(6));
            }
        } catch (Exception e) {
        }
        return null;
    }

    public Account checkAccountExistByUsernameAndEmail(String username, String email) {
        String query = "select * from Account where [user]=? and [email]=?";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            ps.setString(1, username);
            ps.setString(2, email);
            rs = ps.executeQuery();
            while (rs.next()) {
                return new Account(rs.getInt(1),
                        rs.getString(2),
                        rs.getString(3),
                        rs.getInt(4),
                        rs.getInt(5),
                        rs.getString(6));
            }
        } catch (Exception e) {
        }
        return null;
    }

    public void singup(String user, String pass, String email) {
        String query = "insert into Account\n"
                + "values(?,?,0,0,?)";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            ps.setString(1, user);
            ps.setString(2, pass);
            ps.setString(3, email);
            ps.executeUpdate();
        } catch (Exception e) {
        }
    }

    public void signup(String user, String pass, String email) throws SQLException {
        String query = "insert into Account([user], pass, isSell, isAdmin, email) values(?,?,0,0,?)";
        try (Connection connection = new DBContext().getConnection()) {
            if (connection == null) throw new SQLException("Khong the ket noi co so du lieu");
            try (PreparedStatement statement = connection.prepareStatement(query)) {
                statement.setString(1, user);
                statement.setString(2, pass);
                statement.setString(3, email);
                statement.executeUpdate();
            }
        }
    }

    public void deleteAccount(String id) {
        String query = "delete from Account where uID= ?";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            ps.setString(1, id);
            ps.executeUpdate();
        } catch (Exception e) {
        }
    }

    public void insertAccount(String user, String pass, String isSell,
            String isAdmin, String email) {
        String query = "insert Account([user], pass, isSell, isAdmin, email)\r\n"
                + "values(?,?,?,?,?)";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            ps.setString(1, user);
            ps.setString(2, pass);
            ps.setString(3, isSell);
            ps.setString(4, isAdmin);
            ps.setString(5, email);
            ps.executeUpdate();
        } catch (Exception e) {
        }
    }

    public void editProfile(String username, String password, String email, int uID) {
        String query = "update Account set [user]=?,\r\n"
                + "[pass]=?,\r\n"
                + "[email]=?\r\n"
                + "where [uID] = ?";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            ps.setString(1, username);
            ps.setString(2, password);
            ps.setString(3, email);
            ps.setInt(4, uID);
            ps.executeUpdate();
        } catch (Exception e) {
        }
    }

    public void deleteAccountWithData(int accountID) throws SQLException {
        String sellerProducts = "(select id from Product where [sell_ID] = ?)";
        String[] queries = {
            "delete from QuantitySold where productID in " + sellerProducts,
            "delete from Review where productID in " + sellerProducts,
            "delete from Cart where productID in " + sellerProducts,
            "delete from InvoiceDetail where productID in " + sellerProducts,
            "delete from Product where [sell_ID] = ?",
            "delete from Cart where [accountID] = ?",
            "delete from Review where [accountID] = ?",
            "delete from InvoiceDetail where maHD in (select maHD from Invoice where [accountID] = ?)",
            "delete from Invoice where [accountID] = ?",
            "delete from TotalSalesSpending where [userID] = ?",
            "delete from Account where uID = ?"
        };
        try (Connection c = new DBContext().getConnection()) {
            if (c == null) {
                throw new SQLException("Khong the ket noi co so du lieu");
            }
            c.setAutoCommit(false);
            try {
                for (String q : queries) {
                    try (PreparedStatement p = c.prepareStatement(q)) {
                        p.setInt(1, accountID);
                        p.executeUpdate();
                    } catch (SQLException ex) {
                        if (!q.contains("InvoiceDetail")) {
                            throw ex;
                        }
                    }
                }
                c.commit();
            } catch (SQLException | RuntimeException ex) {
                try {
                    c.rollback();
                } catch (SQLException ignore) {}
                throw ex;
            }
        }
    }
}
