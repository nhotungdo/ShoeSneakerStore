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

public class ReviewDAO extends DaoSupport {

    public boolean hasPurchased(int accountID, int productID) throws SQLException {
        String sql = "select 1 from Invoice i join InvoiceDetail d on d.maHD=i.maHD "
                + "where i.accountID=? and d.productID=?";
        try (Connection c = new DBContext().getConnection()) {
            if (c == null) throw new SQLException("Khong the ket noi co so du lieu");
            try (PreparedStatement p = c.prepareStatement(sql)) {
                p.setInt(1, accountID);
                p.setInt(2, productID);
                try (ResultSet r = p.executeQuery()) { return r.next(); }
            }
        }
    }

    public Review createReview(int accountID, int productID, String content) throws SQLException {
        java.sql.Date date = getCurrentDate();
        try (Connection c = new DBContext().getConnection()) {
            if (c == null) throw new SQLException("Khong the ket noi co so du lieu");
            try (PreparedStatement p = c.prepareStatement("insert Review(accountID,productID,contentReview,dateReview) values(?,?,?,?)")) {
                p.setInt(1, accountID);
                p.setInt(2, productID);
                p.setString(3, content);
                p.setDate(4, date);
                p.executeUpdate();
            }
        }
        return new Review(accountID, productID, content, date);
    }

    public int countAllReview() {
        String query = "select count(*) from Review";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            rs = ps.executeQuery();
            while (rs.next()) {
                return rs.getInt(1);
            }
        } catch (Exception e) {
        }
        return 0;
    }

    public List<Review> getAllReviewByProductID(String productId) {
        List<Review> list = new ArrayList<>();
        String query = "select * from Review\r\n"
                + "where [productID] =?";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            ps.setString(1, productId);
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new Review(rs.getInt(1),
                        rs.getInt(2),
                        rs.getString(3),
                        rs.getDate(4)
                ));
            }
        } catch (Exception e) {
        }
        return list;
    }

    public Review getNewReview(int accountID, int productID) {
        String query = "select top 1 * from Review\r\n"
                + "where accountID = ? and productID = ?\r\n"
                + "order by dateReview desc";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            ps.setInt(1, accountID);
            ps.setInt(2, productID);
            rs = ps.executeQuery();
            while (rs.next()) {
                return new Review(rs.getInt(1),
                        rs.getInt(2),
                        rs.getString(3),
                        rs.getDate(4));
            }
        } catch (Exception e) {
        }
        return null;
    }

    public void deleteReviewByProductID(String productID) {
        String query = "delete from Review where [productID] = ?";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            ps.setString(1, productID);
            ps.executeUpdate();
        } catch (Exception e) {
        }
    }

    public void deleteReviewByAccountID(String id) {
        String query = "delete from Review where [accountID] = ?";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            ps.setString(1, id);
            ps.executeUpdate();
        } catch (Exception e) {
        }
    }

    public void insertReview(int accountID, int productID, String contentReview) {
        String query = "insert Review(accountID, productID, contentReview, dateReview)\r\n"
                + "values(?,?,?,?)";

        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            ps.setInt(1, accountID);
            ps.setInt(2, productID);
            ps.setString(3, contentReview);
            ps.setDate(4, getCurrentDate());
            ps.executeUpdate();

        } catch (Exception e) {
        }
    }
}
