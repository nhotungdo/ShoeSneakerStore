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
import java.math.BigDecimal;
import java.util.TreeMap;
import entity.CheckoutItem;
import entity.CheckoutSummary;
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

public class InvoiceDAO extends DaoSupport {

    public boolean canViewInvoice(int invoiceID, int accountID, boolean admin) throws SQLException {
        String query = "select 1 from Invoice where maHD = ?" + (admin ? "" : " and accountID = ?");
        try (Connection c = new DBContext().getConnection()) {
            if (c == null) throw new SQLException("Khong the ket noi co so du lieu");
            try (PreparedStatement p = c.prepareStatement(query)) {
                p.setInt(1, invoiceID);
                if (!admin) p.setInt(2, accountID);
                try (ResultSet r = p.executeQuery()) {
                    return r.next();
                }
            }
        }
    }

    private static class OrderLine {
        private final int productID;
        private final int amount;
        private final double price;
        private final int sellID;
        private final String size;

        private OrderLine(int productID, int amount, double price, int sellID, String size) {
            this.productID = productID;
            this.amount = amount;
            this.price = price;
            this.sellID = sellID;
            this.size = size;
        }
    }

    public List<Invoice> getAllInvoice() {
        List<Invoice> list = new ArrayList<>();
        String query = "select * from Invoice";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new Invoice(rs.getInt(1), rs.getInt(2), rs.getDouble(3), rs.getDate(4),
                        rs.getString("receiverName"), rs.getString("receiverPhone"),
                        rs.getString("receiverEmail"), rs.getString("shippingAddress")));
            }
        } catch (Exception e) {
        }
        return list;
    }

    public double totalMoneyDay(int day) {
        String query = "select SUM(total) from Invoice where DATEPART(dw,[date]) = ?";
        try (Connection c = new DBContext().getConnection();
             PreparedStatement p = c != null ? c.prepareStatement(query) : null) {
            if (p != null) {
                p.setInt(1, day);
                try (ResultSet r = p.executeQuery()) {
                    if (r.next()) {
                        return r.getDouble(1);
                    }
                }
            }
        } catch (Exception e) {
        }
        return 0;
    }

    public double totalMoneyMonth(int month) {
        String query = "select SUM(total) from Invoice where MONTH(date)=?";
        try (Connection c = new DBContext().getConnection();
             PreparedStatement p = c != null ? c.prepareStatement(query) : null) {
            if (p != null) {
                p.setInt(1, month);
                try (ResultSet r = p.executeQuery()) {
                    if (r.next()) {
                        return r.getDouble(1);
                    }
                }
            }
        } catch (Exception e) {
        }
        return 0;
    }

    public double sumAllInvoice() {
        String query = "select SUM(total) from Invoice";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            rs = ps.executeQuery();
            while (rs.next()) {
                return rs.getDouble(1);
            }
        } catch (Exception e) {
        }
        return 0;
    }

    public List<Invoice> searchByNgayXuat(String date) {
        List<Invoice> list = new ArrayList<>();
        String query = "select * from Invoice where cast([date] as date) = ?";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            ps.setDate(1, java.sql.Date.valueOf(date));
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new Invoice(rs.getInt(1), rs.getInt(2), rs.getDouble(3), rs.getDate(4),
                        rs.getString("receiverName"), rs.getString("receiverPhone"),
                        rs.getString("receiverEmail"), rs.getString("shippingAddress")));
            }
        } catch (Exception e) {
        }
        return list;
    }

    public void deleteInvoiceByAccountId(String id) {
        String query = "delete from Invoice\n"
                + "where [accountID] = ?";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            ps.setString(1, id);
            ps.executeUpdate();
        } catch (Exception e) {
        }
    }

    public void insertInvoice(int accountID, double total) {
        String query = "insert Invoice(accountID,total,date)\r\n"
                + "values(?,?,?)";

        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            ps.setInt(1, accountID);
            ps.setDouble(2, total);
            ps.setDate(3, getCurrentDate());
            ps.executeUpdate();

        } catch (Exception e) {

        }
    }

   public List<Invoice> getInvoicesByUserAccount(int accountID) {
    String query = "SELECT maHD, accountID, total, [date], receiverName, receiverPhone, receiverEmail, shippingAddress "
            + "FROM Invoice WHERE accountID = ? ORDER BY maHD DESC";
    List<Invoice> invoices = new ArrayList<>();

    try (Connection conn = new DBContext().getConnection();
         PreparedStatement ps = conn.prepareStatement(query)) {
        
        ps.setInt(1, accountID);
        ResultSet rs = ps.executeQuery();
        
        while (rs.next()) {
            Invoice invoice = new Invoice();
            invoice.setMaHD(rs.getInt("maHD"));
            invoice.setAccountID(rs.getInt("accountID"));
            invoice.setTotal(rs.getDouble("total"));
            invoice.setDate(rs.getTimestamp("date"));
            invoice.setReceiverName(rs.getString("receiverName"));
            invoice.setReceiverPhone(rs.getString("receiverPhone"));
            invoice.setReceiverEmail(rs.getString("receiverEmail"));
            invoice.setShippingAddress(rs.getString("shippingAddress"));
            invoices.add(invoice);
        }
    } catch (Exception e) {
        System.err.println("Error retrieving invoices: " + e.getMessage());
        e.printStackTrace();
    }
    return invoices;
}

    public int placeOrder(int accountID, String receiverName, String receiverPhone,
            String receiverEmail, String shippingAddress) throws SQLException {
        return placeOrder(accountID, receiverName, receiverPhone, receiverEmail, shippingAddress, null);
    }

    public int placeOrder(int accountID, String receiverName, String receiverPhone,
            String receiverEmail, String shippingAddress, String expectedFingerprint) throws SQLException {
        try (Connection c = new DBContext().getConnection()) {
            if (c == null) {
                throw new SQLException("Khong the ket noi co so du lieu");
            }
            c.setAutoCommit(false);
            try {
                // Serialize checkouts of the same account, including an empty cart.
                try (PreparedStatement lock = c.prepareStatement("select uID from Account with (UPDLOCK, HOLDLOCK) where uID = ?")) {
                    lock.setInt(1, accountID);
                    try (ResultSet r = lock.executeQuery()) {
                        if (!r.next()) throw new CheckoutException("Tài khoản không còn khả dụng. Vui lòng đăng nhập lại.");
                    }
                }
                CheckoutSummary summary = CartDAO.readCheckoutSummary(c, accountID, true);
                if (summary.isEmpty()) {
                    c.rollback();
                    return -1;
                }
                if (expectedFingerprint != null && !expectedFingerprint.equals(summary.getFingerprint())) {
                    throw new CheckoutException("Giỏ hàng hoặc giá sản phẩm đã thay đổi. Vui lòng kiểm tra lại đơn hàng và xác nhận lần nữa.");
                }

                int maHD = insertInvoiceWithShipping(c, accountID, summary.getTotal().doubleValue(), receiverName,
                        receiverPhone, receiverEmail, shippingAddress);

                Map<Integer, BigDecimal> sellerSales = new TreeMap<>();
                for (CheckoutItem line : summary.getItems()) {
                    sellerSales.merge(line.getSellerID(), line.getLineTotal(), BigDecimal::add);
                    addQuantitySold(c, line.getProductID(), line.getQuantity());
                    insertInvoiceDetail(c, maHD, line.getProductID(), line.getQuantity(), line.getUnitPrice().doubleValue(), line.getSize());
                }
                // Lock statistics consistently so orders for shared sellers do not race on INSERT.
                sellerSales.putIfAbsent(accountID, BigDecimal.ZERO);
                for (Map.Entry<Integer, BigDecimal> seller : sellerSales.entrySet()) {
                    addAccountTotals(c, seller.getKey(), seller.getKey() == accountID ? summary.getTotal() : BigDecimal.ZERO, seller.getValue());
                }

                try (PreparedStatement p = c.prepareStatement("delete from Cart where accountID = ?")) {
                    p.setInt(1, accountID);
                    p.executeUpdate();
                }

                c.commit();
                return maHD;
            } catch (SQLException | RuntimeException ex) {
                try {
                    c.rollback();
                } catch (SQLException rollbackEx) {
                    ex.addSuppressed(rollbackEx);
                }
                throw ex;
            }
        }
    }

    private void ensureInvoiceDetailTable(Connection conn) {
        String sql = "IF OBJECT_ID('dbo.InvoiceDetail', 'U') IS NULL "
                + "BEGIN "
                + "    CREATE TABLE [dbo].[InvoiceDetail]( "
                + "        [id] [int] IDENTITY(1,1) PRIMARY KEY NOT NULL, "
                + "        [maHD] [int] NOT NULL, "
                + "        [productID] [int] NOT NULL, "
                + "        [amount] [int] NOT NULL, "
                + "        [price] [float] NOT NULL, "
                + "        [size] [nvarchar](10) NULL "
                + "    ); "
                + "END";
        try (Statement st = conn.createStatement()) {
            st.execute(sql);
        } catch (SQLException ignore) {
        }
    }

    private void insertInvoiceDetail(Connection conn, int maHD, int productID, int amount, double price, String size) throws SQLException {
        String sql = "insert into InvoiceDetail(maHD, productID, amount, price, size) values(?,?,?,?,?)";
        try (PreparedStatement p = conn.prepareStatement(sql)) {
            p.setInt(1, maHD);
            p.setInt(2, productID);
            p.setInt(3, amount);
            p.setDouble(4, price);
            p.setString(5, size);
            p.executeUpdate();
        }
    }

    public List<InvoiceDetail> getInvoiceDetailsByInvoiceID(int maHD) {
        List<InvoiceDetail> list = new ArrayList<>();
        String query = "SELECT d.id, d.maHD, d.productID, p.name, p.image, d.amount, d.price, d.size "
                + "FROM InvoiceDetail d "
                + "LEFT JOIN Product p ON d.productID = p.id "
                + "WHERE d.maHD = ?";
        try (Connection c = new DBContext().getConnection()) {
            if (c == null) return list;
            ensureInvoiceDetailTable(c);
            try (PreparedStatement p = c.prepareStatement(query)) {
                p.setInt(1, maHD);
                try (ResultSet r = p.executeQuery()) {
                    while (r.next()) {
                        list.add(new InvoiceDetail(
                                r.getInt("id"),
                                r.getInt("maHD"),
                                r.getInt("productID"),
                                r.getString("name"),
                                r.getString("image"),
                                r.getInt("amount"),
                                r.getDouble("price"),
                                r.getString("size")
                        ));
                    }
                }
            }
        } catch (SQLException ex) {
            java.util.logging.Logger.getLogger(DAO.class.getName()).log(java.util.logging.Level.SEVERE, null, ex);
        }
        return list;
    }

    private List<OrderLine> getCartLines(Connection conn, int accountID) throws SQLException {
        List<OrderLine> lines = new ArrayList<>();
        String query = "select c.productID, c.amount, p.price, p.sell_ID, c.size "
                + "from Cart c with (UPDLOCK, HOLDLOCK) inner join Product p on p.id = c.productID "
                + "where c.accountID = ?";
        try (PreparedStatement p = conn.prepareStatement(query)) {
            p.setInt(1, accountID);
            try (ResultSet r = p.executeQuery()) {
                while (r.next()) {
                    lines.add(new OrderLine(r.getInt("productID"),
                            r.getInt("amount"),
                            r.getDouble("price"),
                            r.getInt("sell_ID"),
                            r.getString("size")));
                }
            }
        }
        return lines;
    }

    private int insertInvoiceWithShipping(Connection conn, int accountID, double total,
            String receiverName, String receiverPhone, String receiverEmail,
            String shippingAddress) throws SQLException {
        String query = "insert Invoice(accountID, total, [date], receiverName, "
                + "receiverPhone, receiverEmail, shippingAddress) values(?,?,?,?,?,?,?)";
        try (PreparedStatement p = conn.prepareStatement(query, Statement.RETURN_GENERATED_KEYS)) {
            p.setInt(1, accountID);
            p.setDouble(2, total);
            p.setDate(3, getCurrentDate());
            p.setString(4, receiverName);
            p.setString(5, receiverPhone);
            p.setString(6, receiverEmail);
            p.setString(7, shippingAddress);
            p.executeUpdate();
            try (ResultSet r = p.getGeneratedKeys()) {
                if (r.next()) {
                    return r.getInt(1);
                }
            }
        }
        throw new SQLException("Khong lay duoc ma hoa don vua tao");
    }

    private void addSellerSales(Connection conn, int sellID, double amount) throws SQLException {
        if (!existsTotalSalesSpending(conn, sellID)) {
            insertTotalSalesSpending(conn, sellID, 0, amount);
            return;
        }
        String query = "update TotalSalesSpending set TotalSales = isnull(TotalSales, 0) + ? where [userID] = ?";
        try (PreparedStatement p = conn.prepareStatement(query)) {
            p.setDouble(1, amount);
            p.setInt(2, sellID);
            p.executeUpdate();
        }
    }

    private void addTotalSpending(Connection conn, int accountID, double amount) throws SQLException {
        if (!existsTotalSalesSpending(conn, accountID)) {
            insertTotalSalesSpending(conn, accountID, amount, 0);
            return;
        }
        String query = "update TotalSalesSpending set TotalSpending = isnull(TotalSpending, 0) + ? where [userID] = ?";
        try (PreparedStatement p = conn.prepareStatement(query)) {
            p.setDouble(1, amount);
            p.setInt(2, accountID);
            p.executeUpdate();
        }
    }

    private boolean existsTotalSalesSpending(Connection conn, int userID) throws SQLException {
        String query = "select 1 from TotalSalesSpending with (UPDLOCK, HOLDLOCK) where [userID] = ?";
        try (PreparedStatement p = conn.prepareStatement(query)) {
            p.setInt(1, userID);
            try (ResultSet r = p.executeQuery()) {
                return r.next();
            }
        }
    }

    private void insertTotalSalesSpending(Connection conn, int userID, double tongChiTieu,
            double tongBanHang) throws SQLException {
        String query = "insert TotalSalesSpending(userID, TotalSpending, TotalSales) values(?,?,?)";
        try (PreparedStatement p = conn.prepareStatement(query)) {
            p.setInt(1, userID);
            p.setDouble(2, tongChiTieu);
            p.setDouble(3, tongBanHang);
            p.executeUpdate();
        }
    }

    private void addAccountTotals(Connection conn, int userID, BigDecimal spending, BigDecimal sales)
            throws SQLException {
        // Cong don chi tieu / doanh thu cua tai khoan; tao dong thong ke neu chua co (khoa de khong chen trung).
        String query = "if exists (select 1 from TotalSalesSpending with (UPDLOCK, HOLDLOCK) where userID = ?) "
                + "update TotalSalesSpending set TotalSpending = isnull(TotalSpending, 0) + ?, "
                + "TotalSales = isnull(TotalSales, 0) + ? where userID = ? "
                + "else insert TotalSalesSpending(userID, TotalSpending, TotalSales) values (?, ?, ?)";
        try (PreparedStatement p = conn.prepareStatement(query)) {
            p.setInt(1, userID);
            p.setDouble(2, spending.doubleValue());
            p.setDouble(3, sales.doubleValue());
            p.setInt(4, userID);
            p.setInt(5, userID);
            p.setDouble(6, spending.doubleValue());
            p.setDouble(7, sales.doubleValue());
            p.executeUpdate();
        }
    }

    private void addQuantitySold(Connection conn, int productID, int amount) throws SQLException {
        String query = "if exists (select 1 from QuantitySold with (UPDLOCK, HOLDLOCK) where [productID] = ?) "
                + "update QuantitySold set [quantity] = isnull([quantity], 0) + ? where [productID] = ? "
                + "else insert QuantitySold([productID], [quantity]) values (?, ?)";
        try (PreparedStatement p = conn.prepareStatement(query)) {
            p.setInt(1, productID);
            p.setInt(2, amount);
            p.setInt(3, productID);
            p.setInt(4, productID);
            p.setInt(5, amount);
            p.executeUpdate();
        }
    }
}
