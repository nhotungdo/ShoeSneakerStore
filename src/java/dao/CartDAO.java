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

public class CartDAO extends DaoSupport {

    public entity.CheckoutSummary getCheckoutSummary(int accountID) throws SQLException {
        try (Connection c = new DBContext().getConnection()) {
            if (c == null) throw new SQLException("Khong the ket noi co so du lieu");
            return readCheckoutSummary(c, accountID, false);
        }
    }

    static entity.CheckoutSummary readCheckoutSummary(Connection c, int accountID, boolean lock) throws SQLException {
        String query = "select c.maCart, c.productID, c.amount, c.size, p.name, p.image, p.color, p.price, p.sell_ID "
                + "from Cart c" + (lock ? " with (UPDLOCK, HOLDLOCK)" : "")
                + " left join Product p" + (lock ? " with (HOLDLOCK)" : "")
                + " on p.id = c.productID where c.accountID = ? order by c.productID, c.maCart";
        List<entity.CheckoutItem> items = new ArrayList<>();
        try (PreparedStatement p = c.prepareStatement(query)) {
            p.setInt(1, accountID);
            try (ResultSet r = p.executeQuery()) {
                while (r.next()) {
                    if (r.getObject("price") == null) throw new CheckoutException("Có sản phẩm không còn khả dụng. Vui lòng cập nhật giỏ hàng.");
                    items.add(new entity.CheckoutItem(r.getInt("maCart"), r.getInt("productID"),
                            r.getInt("sell_ID"), r.getInt("amount"), r.getString("name"),
                            r.getString("image"), r.getString("color"), r.getString("size"), r.getDouble("price")));
                }
            }
            return new entity.CheckoutSummary(items);
        } catch (IllegalArgumentException ex) {
            throw new CheckoutException(ex.getMessage());
        }
    }

    public void addItem(int accountID, int productID, int amount, String size) throws SQLException {
        if (amount < 1 || amount > 999 || size == null || size.trim().isEmpty() || size.length() > 10) {
            throw new IllegalArgumentException("So luong hoac kich thuoc khong hop le");
        }
        try (Connection c = new DBContext().getConnection()) {
            if (c == null) throw new SQLException("Khong the ket noi co so du lieu");
            c.setTransactionIsolation(Connection.TRANSACTION_SERIALIZABLE);
            c.setAutoCommit(false);
            try {
                String query = "select maCart, amount from Cart with (UPDLOCK, HOLDLOCK) "
                        + "where accountID = ? and productID = ? and size = ?";
                int cartID = 0;
                int quantity = amount;
                try (PreparedStatement p = c.prepareStatement(query)) {
                    p.setInt(1, accountID);
                    p.setInt(2, productID);
                    p.setString(3, size);
                    try (ResultSet r = p.executeQuery()) {
                        if (r.next()) {
                            cartID = r.getInt("maCart");
                            quantity = Math.addExact(r.getInt("amount"), amount);
                        }
                    }
                }
                if (quantity > 999) throw new IllegalArgumentException("Toi da 999 san pham moi kich thuoc");
                if (cartID == 0) {
                    try (PreparedStatement p = c.prepareStatement("insert Cart(accountID,productID,amount,size) values(?,?,?,?)")) {
                        p.setInt(1, accountID);
                        p.setInt(2, productID);
                        p.setInt(3, quantity);
                        p.setString(4, size);
                        p.executeUpdate();
                    }
                } else {
                    try (PreparedStatement p = c.prepareStatement("update Cart set amount = ? where maCart = ? and accountID = ?")) {
                        p.setInt(1, quantity);
                        p.setInt(2, cartID);
                        p.setInt(3, accountID);
                        p.executeUpdate();
                    }
                }
                c.commit();
            } catch (SQLException | RuntimeException ex) {
                c.rollback();
                throw ex;
            }
        }
    }

    public boolean changeQuantity(int accountID, int cartID, int delta) throws SQLException {
        if (delta != 1 && delta != -1) throw new IllegalArgumentException("Invalid quantity change");
        String query = "update Cart set amount = amount + ? where accountID = ? and maCart = ? "
                + "and amount + ? between 1 and 999";
        try (Connection c = new DBContext().getConnection()) {
            if (c == null) throw new SQLException("Khong the ket noi co so du lieu");
            try (PreparedStatement p = c.prepareStatement(query)) {
                p.setInt(1, delta);
                p.setInt(2, accountID);
                p.setInt(3, cartID);
                p.setInt(4, delta);
                return p.executeUpdate() == 1;
            }
        }
    }

    public boolean removeItem(int accountID, int cartID) throws SQLException {
        try (Connection c = new DBContext().getConnection()) {
            if (c == null) throw new SQLException("Khong the ket noi co so du lieu");
            try (PreparedStatement p = c.prepareStatement("delete from Cart where accountID = ? and maCart = ?")) {
                p.setInt(1, accountID);
                p.setInt(2, cartID);
                return p.executeUpdate() == 1;
            }
        }
    }

    public List<Cart> getCartByAccountID(int accountID) {
        List<Cart> list = new ArrayList<>();
        String query = "select * from Cart where accountID = ?";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            ps.setInt(1, accountID);
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new Cart(rs.getInt(1),
                        rs.getInt(2),
                        rs.getInt(3),
                        rs.getInt(4),
                        rs.getString(5)));
            }
        } catch (Exception e) {
        }
        return list;
    }

    public Cart checkCartExist(int accountID, int productID) {

        String query = "select * from Cart\r\n"
                + "where [accountID] = ? and [productID] = ?";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            ps.setInt(1, accountID);
            ps.setInt(2, productID);
            rs = ps.executeQuery();
            while (rs.next()) {
                return new Cart(rs.getInt(1),
                        rs.getInt(2),
                        rs.getInt(3),
                        rs.getInt(4),
                        rs.getString(5));
            }
        } catch (Exception e) {
        }
        return null;
    }

    public void deleteCartByAccountID(int accountID) {
        String query = "delete from Cart \r\n"
                + "where [accountID]=?";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            ps.setInt(1, accountID);
            ps.executeUpdate();
        } catch (Exception e) {
        }
    }

    public void deleteCartByAccountIDAndProductID(int accountID, int productID) {
        String query = "delete from Cart where accountID = ? and productID = ?";
        try (Connection connection = new DBContext().getConnection()) {
            if (connection == null) return;
            try (PreparedStatement statement = connection.prepareStatement(query)) {
                statement.setInt(1, accountID);
                statement.setInt(2, productID);
                statement.executeUpdate();
            }
        } catch (SQLException ex) {
            java.util.logging.Logger.getLogger(CartDAO.class.getName()).log(java.util.logging.Level.SEVERE, null, ex);
        }
    }

    public void deleteCartByProductID(String productID) {
        String query = "delete from Cart where [productID]=?";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            ps.setString(1, productID);
            ps.executeUpdate();
        } catch (Exception e) {
        }
    }

    public void deleteCart(int productID) {
        String query = "delete from Cart where productID = ?";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            ps.setInt(1, productID);
            ps.executeUpdate();
        } catch (Exception e) {
        }
    }

    public void insertCart(int accountID, int productID, int amount, String size) {
        String query = "insert Cart(accountID, productID, amount,size)\r\n"
                + "values(?,?,?,?)";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            ps.setInt(1, accountID);
            ps.setInt(2, productID);
            ps.setInt(3, amount);
            ps.setString(4, size);
            ps.executeUpdate();
        } catch (Exception e) {
        }
    }

    public void editAmountAndSizeCart(int accountID, int productID, int amount, String size) {
        String query = "update Cart set [amount]=?,\r\n"
                + "[size]=?\r\n"
                + "where [accountID]=? and [productID]=?";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            ps.setInt(1, amount);
            ps.setString(2, size);
            ps.setInt(3, accountID);
            ps.setInt(4, productID);
            ps.executeUpdate();
        } catch (Exception e) {
        }
    }

    public void editAmountCart(int accountID, int productID, int amount) {
        String query = "update Cart set [amount]=?\r\n"
                + "where [accountID]=? and [productID]=?";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            ps.setInt(1, amount);
            ps.setInt(2, accountID);
            ps.setInt(3, productID);
            ps.executeUpdate();
        } catch (Exception e) {
        }
    }
}
