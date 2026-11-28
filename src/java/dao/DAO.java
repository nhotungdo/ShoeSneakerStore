/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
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

public class DAO {

    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    public List<Product> getAllProduct() {
        List<Product> list = new ArrayList<>();
        String query = "select * from Product";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new Product(rs.getInt(1),
                        rs.getString(2),
                        rs.getString(3),
                        rs.getDouble(4),
                        rs.getString(5),
                        rs.getString(6),
                        rs.getString(9),
                        rs.getString(10),
                        rs.getString(11),
                        rs.getString(12),
                        rs.getString(13),
                        rs.getString(14)));
            }
        } catch (Exception e) {
        }
        return list;
    }

    public List<QuantitySold> getTop10SanPhamBanChay() {
        List<QuantitySold> list = new ArrayList<>();
        String query = "select top(10) *\r\n"
                + "from QuantitySold\r\n"
                + "order by quantity desc";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new QuantitySold(rs.getInt(1),
                        rs.getInt(2)
                ));
            }
        } catch (Exception e) {
        }
        return list;
    }

    public List<Invoice> getAllInvoice() {
        List<Invoice> list = new ArrayList<>();
        String query = "select * from Invoice";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new Invoice(rs.getInt(1),
                        rs.getInt(2),
                        rs.getDouble(3),
                        rs.getDate(4)
                ));
            }
        } catch (Exception e) {
        }
        return list;
    }

    public int countAllProductBySellID(int sell_ID) {
        String query = "select count(*) from Product where sell_ID=?";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            ps.setInt(1, sell_ID);
            rs = ps.executeQuery();
            while (rs.next()) {
                return rs.getInt(1);
            }
        } catch (Exception e) {
        }
        return 0;
    }

    public int getSellIDByProductID(int productID) {
        String query = "select sell_ID\r\n"
                + "from Product\r\n"
                + "where [id]=?";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            ps.setInt(1, productID);
            rs = ps.executeQuery();
            while (rs.next()) {
                return rs.getInt(1);
            }
        } catch (Exception e) {
        }
        return 0;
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

    public int countAllProduct() {
        String query = "select count(*) from Product";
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

    public int getCateIDByProductID(String id) {
        String query = "select [cateID] from Product\r\n"
                + "where [id] =?";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            ps.setString(1, id);
            rs = ps.executeQuery();
            while (rs.next()) {
                return rs.getInt(1);
            }
        } catch (Exception e) {
        }
        return 0;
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

    public List<Supplier> getAllSupplier() {
        List<Supplier> list = new ArrayList<>();
        String query = "select * from Supplier";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new Supplier(rs.getInt(1),
                        rs.getString(2),
                        rs.getString(3),
                        rs.getString(4),
                        rs.getString(5),
                        rs.getInt(6)));
            }
        } catch (Exception e) {
        }
        return list;
    }

    public List<TotalSalesSpending> getTop5KhachHang() {
        List<TotalSalesSpending> list = new ArrayList<>();
        String query = "select top(5) *\r\n"
                + "from TotalSalesSpending\r\n"
                + "order by TotalSpending desc";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new TotalSalesSpending(rs.getInt(1),
                        rs.getDouble(2),
                        rs.getDouble(3)
                ));
            }
        } catch (Exception e) {
        }
        return list;
    }

    public List<TotalSalesSpending> getTop5NhanVien() {
        List<TotalSalesSpending> list = new ArrayList<>();
        String query = "select top(5) *\r\n"
                + "from TotalSalesSpending\r\n"
                + "order by TotalSales desc";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new TotalSalesSpending(rs.getInt(1),
                        rs.getDouble(2),
                        rs.getDouble(3)
                ));
            }
        } catch (Exception e) {
        }
        return list;
    }

    public List<Product> getTop3() {
        List<Product> list = new ArrayList<>();
        String query = "select top 3 * from Product";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new Product(rs.getInt(1),
                        rs.getString(2),
                        rs.getString(3),
                        rs.getDouble(4),
                        rs.getString(5),
                        rs.getString(6),
                        rs.getString(9),
                        rs.getString(10),
                        rs.getString(11),
                        rs.getString(12),
                        rs.getString(13),
                        rs.getString(14)));
            }
        } catch (Exception e) {
        }
        return list;
    }









    public List<Product> getProductByCID(String cid) {
        List<Product> list = new ArrayList<>();
        String query = "select * from Product\n"
                + "where cateID = ?";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            ps.setString(1, cid);
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new Product(rs.getInt(1),
                        rs.getString(2),
                        rs.getString(3),
                        rs.getDouble(4),
                        rs.getString(5),
                        rs.getString(6),
                        rs.getString(9),
                        rs.getString(10),
                        rs.getString(11),
                        rs.getString(12),
                        rs.getString(13),
                        rs.getString(14)));
            }
        } catch (Exception e) {
        }
        return list;
    }

    public List<Product> getProductBySellIDAndIndex(int id, int indexPage) {
        List<Product> list = new ArrayList<>();
        String query = "select * from Product \r\n"
                + "where sell_ID = ?\r\n"
                + "order by [id]\r\n"
                + "offset ? rows\r\n"
                + "fetch next 5 rows only";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            ps.setInt(1, id);
            ps.setInt(2, (indexPage - 1) * 5);
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new Product(rs.getInt(1),
                        rs.getString(2),
                        rs.getString(3),
                        rs.getDouble(4),
                        rs.getString(5),
                        rs.getString(6),
                        rs.getString(9),
                        rs.getString(10),
                        rs.getString(11),
                        rs.getString(12),
                        rs.getString(13),
                        rs.getString(14)));
            }
        } catch (Exception e) {
        }
        return list;
    }

    public List<Product> getProductByIndex(int indexPage) {
        List<Product> list = new ArrayList<>();
        String query = "select * from Product \r\n"
                + "order by [id]\r\n"
                + "offset ? rows\r\n"
                + "fetch next 9 rows only";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            ps.setInt(1, (indexPage - 1) * 9);
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new Product(rs.getInt(1),
                        rs.getString(2),
                        rs.getString(3),
                        rs.getDouble(4),
                        rs.getString(5),
                        rs.getString(6),
                        rs.getString(9),
                        rs.getString(10),
                        rs.getString(11),
                        rs.getString(12),
                        rs.getString(13),
                        rs.getString(14)));
            }
        } catch (Exception e) {
        }
        return list;
    }

    public List<Product> searchByName(String txtSearch) {
        List<Product> list = new ArrayList<>();
        String query = "select * from Product\n"
                + "where [name] like ?";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            ps.setString(1, "%" + txtSearch + "%");
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new Product(rs.getInt(1),
                        rs.getString(2),
                        rs.getString(3),
                        rs.getDouble(4),
                        rs.getString(5),
                        rs.getString(6),
                        rs.getString(9),
                        rs.getString(10),
                        rs.getString(11),
                        rs.getString(12),
                        rs.getString(13),
                        rs.getString(14)));
            }
        } catch (Exception e) {
        }
        return list;
    }

    public List<Invoice> searchByNgayXuat(String date) {
        List<Invoice> list = new ArrayList<>();
        String query = "select * from Invoice\r\n"
                + "where [date] ='" + date + "'";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
//            ps.setString(1,date);
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new Invoice(rs.getInt(1),
                        rs.getInt(2),
                        rs.getDouble(3),
                        rs.getDate(4)
                ));
            }
        } catch (Exception e) {
        }
        return list;
    }

    public List<Product> searchPriceUnder100() {
        List<Product> list = new ArrayList<>();
        String query = "select * from Product\r\n"
                + "where [price] < 100";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new Product(rs.getInt(1),
                        rs.getString(2),
                        rs.getString(3),
                        rs.getDouble(4),
                        rs.getString(5),
                        rs.getString(6),
                        rs.getString(9),
                        rs.getString(10),
                        rs.getString(11),
                        rs.getString(12),
                        rs.getString(13),
                        rs.getString(14)));
            }
        } catch (Exception e) {
        }
        return list;
    }

    public List<Product> searchPrice100To200() {
        List<Product> list = new ArrayList<>();
        String query = "select * from Product\r\n"
                + "where [price] >= 100 and [price]<=200";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new Product(rs.getInt(1),
                        rs.getString(2),
                        rs.getString(3),
                        rs.getDouble(4),
                        rs.getString(5),
                        rs.getString(6),
                        rs.getString(9),
                        rs.getString(10),
                        rs.getString(11),
                        rs.getString(12),
                        rs.getString(13),
                        rs.getString(14)));
            }
        } catch (Exception e) {
        }
        return list;
    }

    public List<Product> searchColorWhite() {
        List<Product> list = new ArrayList<>();
        String query = "select * from Product\r\n"
                + "where color = 'White'";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new Product(rs.getInt(1),
                        rs.getString(2),
                        rs.getString(3),
                        rs.getDouble(4),
                        rs.getString(5),
                        rs.getString(6),
                        rs.getString(9),
                        rs.getString(10),
                        rs.getString(11),
                        rs.getString(12),
                        rs.getString(13),
                        rs.getString(14)));
            }
        } catch (Exception e) {
        }
        return list;
    }

    public List<Product> searchColorBlack() {
        List<Product> list = new ArrayList<>();
        String query = "select * from Product\r\n"
                + "where color = 'Black'";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new Product(rs.getInt(1),
                        rs.getString(2),
                        rs.getString(3),
                        rs.getDouble(4),
                        rs.getString(5),
                        rs.getString(6),
                        rs.getString(9),
                        rs.getString(10),
                        rs.getString(11),
                        rs.getString(12),
                        rs.getString(13),
                        rs.getString(14)));
            }
        } catch (Exception e) {
        }
        return list;
    }

    public List<Product> searchColorGreen() {
        List<Product> list = new ArrayList<>();
        String query = "select * from Product\r\n"
                + "where color = 'Green'";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new Product(rs.getInt(1),
                        rs.getString(2),
                        rs.getString(3),
                        rs.getDouble(4),
                        rs.getString(5),
                        rs.getString(6),
                        rs.getString(9),
                        rs.getString(10),
                        rs.getString(11),
                        rs.getString(12),
                        rs.getString(13),
                        rs.getString(14)));
            }
        } catch (Exception e) {
        }
        return list;
    }

    public List<Product> searchColorGray() {
        List<Product> list = new ArrayList<>();
        String query = "select * from Product where color = 'Gray' or color = 'Grey'";
        try (Connection c = new DBContext().getConnection();
             PreparedStatement p = c != null ? c.prepareStatement(query) : null) {
            if (p != null) {
                try (ResultSet r = p.executeQuery()) {
                    while (r.next()) {
                        list.add(new Product(r.getInt(1),
                                r.getString(2),
                                r.getString(3),
                                r.getDouble(4),
                                r.getString(5),
                                r.getString(6),
                                r.getString(9),
                                r.getString(10),
                                r.getString(11),
                                r.getString(12),
                                r.getString(13),
                                r.getString(14)));
                    }
                }
            }
        } catch (Exception e) {
        }
        return list;
    }

    public List<Product> searchByPriceMinToMax(String priceMin, String priceMax) {
        List<Product> list = new ArrayList<>();
        String query = "select * from Product\r\n"
                + "where [price] >= ? and [price]<=?";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            ps.setString(1, priceMin);
            ps.setString(2, priceMax);
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new Product(rs.getInt(1),
                        rs.getString(2),
                        rs.getString(3),
                        rs.getDouble(4),
                        rs.getString(5),
                        rs.getString(6),
                        rs.getString(9),
                        rs.getString(10),
                        rs.getString(11),
                        rs.getString(12),
                        rs.getString(13),
                        rs.getString(14)));
            }
        } catch (Exception e) {
        }
        return list;
    }

    public List<Product> searchPriceAbove200() {
        List<Product> list = new ArrayList<>();
        String query = "select * from Product\r\n"
                + "where [price] > 200";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new Product(rs.getInt(1),
                        rs.getString(2),
                        rs.getString(3),
                        rs.getDouble(4),
                        rs.getString(5),
                        rs.getString(6),
                        rs.getString(9),
                        rs.getString(10),
                        rs.getString(11),
                        rs.getString(12),
                        rs.getString(13),
                        rs.getString(14)));
            }
        } catch (Exception e) {
        }
        return list;
    }

    public List<Product> getRelatedProduct(int cateIDProductDetail) {
        List<Product> list = new ArrayList<>();
        String query = "select top 4 * from product\r\n"
                + "where [cateID] =?\r\n"
                + "order by id desc";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            ps.setInt(1, cateIDProductDetail);
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new Product(rs.getInt(1),
                        rs.getString(2),
                        rs.getString(3),
                        rs.getDouble(4),
                        rs.getString(5),
                        rs.getString(6),
                        rs.getString(9),
                        rs.getString(10),
                        rs.getString(11),
                        rs.getString(12),
                        rs.getString(13),
                        rs.getString(14)));
            }
        } catch (Exception e) {
        }
        return list;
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

    public Product getProductByID(String id) {
        String query = "select * from Product\n"
                + "where id = ?";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            ps.setString(1, id);
            rs = ps.executeQuery();
            while (rs.next()) {
                return new Product(rs.getInt(1),
                        rs.getString(2),
                        rs.getString(3),
                        rs.getDouble(4),
                        rs.getString(5),
                        rs.getString(6),
                        rs.getString(9),
                        rs.getString(10),
                        rs.getString(11),
                        rs.getString(12),
                        rs.getString(13),
                        rs.getString(14));
            }
        } catch (Exception e) {
        }
        return null;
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

    public TotalSalesSpending checkTongChiTieuBanHangExist(int userID) {

        String query = "select * from TotalSalesSpending where [userID]=?";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            ps.setInt(1, userID);

            rs = ps.executeQuery();
            while (rs.next()) {
                return new TotalSalesSpending(rs.getInt(1),
                        rs.getDouble(2),
                        rs.getDouble(3)
                );
            }
        } catch (Exception e) {
        }
        return null;
    }

    public QuantitySold checkSoLuongDaBanExist(int productID) {

        String query = "select * from QuantitySold where productID = ?";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            ps.setInt(1, productID);

            rs = ps.executeQuery();
            while (rs.next()) {
                return new QuantitySold(rs.getInt(1),
                        rs.getInt(2)
                );
            }
        } catch (Exception e) {
        }
        return null;
    }

    public List<Category> getAllCategory() {
        List<Category> list = new ArrayList<>();
        String query = "select * from Category";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new Category(rs.getInt(1),
                        rs.getString(2)));
            }
        } catch (Exception e) {
        }
        return list;
    }

//
    public Product getLast() {
        String query = "select top 1 * from Product\n"
                + "order by id desc";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            rs = ps.executeQuery();
            while (rs.next()) {
                return new Product(rs.getInt(1),
                        rs.getString(2),
                        rs.getString(3),
                        rs.getDouble(4),
                        rs.getString(5),
                        rs.getString(6),
                        rs.getString(7),
                        rs.getString(8),
                        rs.getString(9),
                        rs.getString(10),
                        rs.getString(11),
                        rs.getString(12));
            }
        } catch (Exception e) {
        }
        return null;
    }

    public List<Product> get8Last() {
        List<Product> list = new ArrayList<>();
        String query = "select top 8 * from Product order by id desc";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new Product(rs.getInt(1),
                        rs.getString(2),
                        rs.getString(3),
                        rs.getDouble(4),
                        rs.getString(5),
                        rs.getString(6),
                        rs.getString(9),
                        rs.getString(10),
                        rs.getString(11),
                        rs.getString(12),
                        rs.getString(13),
                        rs.getString(14)));
            }
        } catch (Exception e) {
        }
        return list;
    }

    public List<Product> get4NikeLast() {
        List<Product> list = new ArrayList<>();
        String query = "select top 4 * from Product\r\n"
                + "where cateID = 2\r\n"
                + "order by id desc";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new Product(rs.getInt(1),
                        rs.getString(2),
                        rs.getString(3),
                        rs.getDouble(4),
                        rs.getString(5),
                        rs.getString(6),
                        rs.getString(9),
                        rs.getString(10),
                        rs.getString(11),
                        rs.getString(12),
                        rs.getString(13),
                        rs.getString(14)));
            }
        } catch (Exception e) {
        }
        return list;
    }

    public List<Product> get4NewBalanceLast() {
        List<Product> list = new ArrayList<>();
        String query = "select top 4 * from Product\r\n"
                + "where cateID = 3\r\n"
                + "order by id desc";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new Product(rs.getInt(1),
                        rs.getString(2),
                        rs.getString(3),
                        rs.getDouble(4),
                        rs.getString(5),
                        rs.getString(6),
                        rs.getString(9),
                        rs.getString(10),
                        rs.getString(11),
                        rs.getString(12),
                        rs.getString(13),
                        rs.getString(14)));
            }
        } catch (Exception e) {
        }
        return list;
    }

    public List<Product> get4PumaLast() {
        List<Product> list = new ArrayList<>();
        String query = "select top 4 * from Product\r\n"
                + "where cateID =5\r\n"
                + "order by id desc";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new Product(rs.getInt(1),
                        rs.getString(2),
                        rs.getString(3),
                        rs.getDouble(4),
                        rs.getString(5),
                        rs.getString(6),
                        rs.getString(9),
                        rs.getString(10),
                        rs.getString(11),
                        rs.getString(12),
                        rs.getString(13),
                        rs.getString(14)));
            }
        } catch (Exception e) {
        }
        return list;
    }

    public List<Product> get4GiayKhacLast() {
        List<Product> list = new ArrayList<>();
        String query = "select top 4 * from Product\r\n"
                + "where cateID = 6\r\n"
                + "order by id desc";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new Product(rs.getInt(1),
                        rs.getString(2),
                        rs.getString(3),
                        rs.getDouble(4),
                        rs.getString(5),
                        rs.getString(6),
                        rs.getString(9),
                        rs.getString(10),
                        rs.getString(11),
                        rs.getString(12),
                        rs.getString(13),
                        rs.getString(14)));
            }
        } catch (Exception e) {
        }
        return list;
    }

    public List<Product> get4MLBLast() {
        List<Product> list = new ArrayList<>();
        String query = "select top 4 * from Product\r\n"
                + "where cateID = 4\r\n"
                + "order by id desc";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new Product(rs.getInt(1),
                        rs.getString(2),
                        rs.getString(3),
                        rs.getDouble(4),
                        rs.getString(5),
                        rs.getString(6),
                        rs.getString(9),
                        rs.getString(10),
                        rs.getString(11),
                        rs.getString(12),
                        rs.getString(13),
                        rs.getString(14)));
            }
        } catch (Exception e) {
        }
        return list;
    }

    public List<Product> get4AdidasLast() {
        List<Product> list = new ArrayList<>();
        String query = "select top 4 * from Product\r\n"
                + "where cateID = 1\r\n"
                + "order by id desc";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new Product(rs.getInt(1),
                        rs.getString(2),
                        rs.getString(3),
                        rs.getDouble(4),
                        rs.getString(5),
                        rs.getString(6),
                        rs.getString(9),
                        rs.getString(10),
                        rs.getString(11),
                        rs.getString(12),
                        rs.getString(13),
                        rs.getString(14)));
            }
        } catch (Exception e) {
        }
        return list;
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

    public Review getNewReview(int accountID, int productID) {
        String query = "select top 1 * from Review\r\n"
                + "where accountID = ? and productID = ?\r\n"
                + "order by maReview desc";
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

    public void deleteTongChiTieuBanHangByUserID(String id) {
        String query = "delete from TotalSalesSpending\n"
                + "where [userID] = ?";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            ps.setString(1, id);
            ps.executeUpdate();
        } catch (Exception e) {
        }
    }

    public void deleteProduct(String pid) {
        String query = "delete from Product\n"
                + "where [id] = ?";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            ps.setString(1, pid);
            ps.executeUpdate();
        } catch (Exception e) {
        }
    }

    public void deleteProductBySellID(String id) {
        String query = "delete from Product\n"
                + "where [sell_ID] = ?";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            ps.setString(1, id);
            ps.executeUpdate();
        } catch (Exception e) {
        }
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

    public void deleteSoLuongDaBanByProductID(String productID) {
        String query = "delete from QuantitySold where [productID]=?";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            ps.setString(1, productID);
            ps.executeUpdate();
        } catch (Exception e) {
        }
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

    public void deleteSupplier(String idSupplier) {
        String query = "delete from Supplier\r\n"
                + "where idSupplier=?";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            ps.setString(1, idSupplier);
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

    public void insertProduct(String name, String image, String price,
            String title, String description, String category, int sid, String model, String color, String delivery, String image2, String image3, String image4) {
        String query = "insert Product([name],[image],[price],[title],\r\n"
                + "[description],[cateID],[sell_ID],[model],\r\n"
                + "[color],[delivery],[image2],[image3],[image4])\r\n"
                + "values(N'" + name + "','" + image + "','" + price + "',N'" + title + "',N'" + description + "','" + category + "','" + sid + "',N'" + model + "',N'" + color + "',N'" + delivery + "','" + image2 + "','" + image3 + "','" + image4 + "')";
        try {

            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            /*
			 * ps.setString(1, name); ps.setString(2, image); ps.setString(3, price);
			 * ps.setString(4, title); ps.setString(5, description); ps.setString(6,
			 * category); ps.setInt(7, sid); ps.setString(8, model); ps.setString(9, color);
			 * ps.setString(10, delivery); ps.setString(11, image2); ps.setString(12,
			 * image3); ps.setString(13, image4);
             */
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

    public void insertTongChiTieuBanHang(int userID, double tongChiTieu, double tongBanHang) {
        String query = "insert TotalSalesSpending(userID,TongChiTieu,TongBanHang)\r\n"
                + "values(?,?,?)";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            ps.setInt(1, userID);
            ps.setDouble(2, tongChiTieu);
            ps.setDouble(3, tongBanHang);

            ps.executeUpdate();
        } catch (Exception e) {
        }
    }

    public void insertSoLuongDaBan(int productID, int quantity) {
        String query = "insert QuantitySold(productID,quantity)\r\n"
                + "values(?,?)";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            ps.setInt(1, productID);
            ps.setInt(2, quantity);

            ps.executeUpdate();
        } catch (Exception e) {
        }
    }

    public void insertSupplier(String nameSupplier, String phoneSupplier, String emailSupplier, String addressSupplier, String cateID) {
        String query = "insert Supplier(nameSupplier, phoneSupplier, emailSupplier, addressSupplier, cateID) \r\n"
                + "values(?,?,?,?,?)";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            ps.setString(1, nameSupplier);
            ps.setString(2, phoneSupplier);
            ps.setString(3, emailSupplier);
            ps.setString(4, addressSupplier);
            ps.setString(5, cateID);
            ps.executeUpdate();
        } catch (Exception e) {
        }
    }

    private static java.sql.Date getCurrentDate() {
        java.util.Date today = new java.util.Date();
        return new java.sql.Date(today.getTime());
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

    public void editProduct(String pname, String pimage, String pprice, String ptitle, String pdescription, String pcategory,
            String pmodel, String pcolor,
            String pdelivery, String pimage2, String pimage3, String pimage4, String pid) {
        String query = "update Product\r\n"
                + "set [name] = ?,\r\n"
                + "[image] = ?,\r\n"
                + "price = ?,\r\n"
                + "title = ?,\r\n"
                + "[description] = ?,\r\n"
                + "cateID = ?,\r\n"
                + "model= ?,\r\n"
                + "color= ?,\r\n"
                + "delivery=?,\r\n"
                + "image2=?,\r\n"
                + "image3=?,\r\n"
                + "image4=?\r\n"
                + "where [id] = ?";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            ps.setString(1, pname);
            ps.setString(2, pimage);
            ps.setString(3, pprice);
            ps.setString(4, ptitle);
            ps.setString(5, pdescription);
            ps.setString(6, pcategory);
            ps.setString(7, pmodel);
            ps.setString(8, pcolor);
            ps.setString(9, pdelivery);
            ps.setString(10, pimage2);
            ps.setString(11, pimage3);
            ps.setString(12, pimage4);
            ps.setString(13, pid);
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

    public void editTongChiTieu(int accountID, double totalMoneyVAT) {
        String query = "exec dbo.proc_UpdateTotalSpending ?,?";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            ps.setInt(1, accountID);
            ps.setDouble(2, totalMoneyVAT);

            ps.executeUpdate();

        } catch (Exception e) {

        }
    }

    public void editSoLuongDaBan(int productID, int soLuongBanThem) {
        String query = "exec dbo.proc_CapNhatSoLuongDaBan ?,?";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            ps.setInt(1, productID);
            ps.setInt(2, soLuongBanThem);

            ps.executeUpdate();

        } catch (Exception e) {

        }
    }

    public void editTongBanHang(int sell_ID, double tongTienBanHangThem) {
        String query = "exec dbo.proc_UpdateTotalSales ?,?";
        try {
            conn = new DBContext().getConnection();//mo ket noi voi sql
            ps = conn.prepareStatement(query);
            ps.setInt(1, sell_ID);
            ps.setDouble(2, tongTienBanHangThem);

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

   public List<Invoice> getInvoicesByUserAccount(int accountID) {
    String query = "SELECT maHD, accountID, total, date FROM Invoice WHERE accountID = ?";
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
            invoices.add(invoice);
        }
    } catch (Exception e) {
        System.err.println("Error retrieving invoices: " + e.getMessage());
        e.printStackTrace();
    }
    return invoices;
}

    public List<ProductWithCategory> getAllProductWithCategory() {
        List<ProductWithCategory> list = new ArrayList<>();
        String query = "SELECT p.*, c.cname FROM Product p " +
                      "INNER JOIN Category c ON p.cateID = c.cid " +
                      "ORDER BY c.cname, p.id";
        try {
            conn = new DBContext().getConnection();
            ps = conn.prepareStatement(query);
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new ProductWithCategory(rs.getInt(1),
                        rs.getString(2),
                        rs.getString(3),
                        rs.getDouble(4),
                        rs.getString(5),
                        rs.getString(6),
                        rs.getString(9),
                        rs.getString(10),
                        rs.getString(11),
                        rs.getString(12),
                        rs.getString(13),
                        rs.getString(14),
                        rs.getString(15))); // cname from Category table
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public Map<String, List<ProductWithCategory>> getProductsGroupedByCategory() {
        Map<String, List<ProductWithCategory>> groupedProducts = new HashMap<>();
        List<ProductWithCategory> allProducts = getAllProductWithCategory();
        
        for (ProductWithCategory product : allProducts) {
            String categoryName = getCategoryFromProductName(product.getName());
            if (!groupedProducts.containsKey(categoryName)) {
                groupedProducts.put(categoryName, new ArrayList<>());
            }
            groupedProducts.get(categoryName).add(product);
        }
        
        return groupedProducts;
    }

    // Phương thức phân loại sản phẩm dựa trên tên sản phẩm
    private String getCategoryFromProductName(String productName) {
        if (productName == null) return "Giày Khác";
        
        String name = productName.toLowerCase();
        
        if (name.contains("nike")) {
            return "Giày Nike";
        } else if (name.contains("adidas")) {
            return "Giày Adidas";
        } else if (name.contains("mlb")) {
            return "Giày MLB";
        } else if (name.contains("puma")) {
            return "Giày Puma";
        } else if (name.contains("fila")) {
            return "Giày Fila";
        } else if (name.contains("new balance")) {
            return "Giày New Balance";
        } else if (name.contains("converse")) {
            return "Giày Converse";
        } else if (name.contains("vans")) {
            return "Giày Vans";
        } else if (name.contains("reebok")) {
            return "Giày Reebok";
        } else if (name.contains("asics")) {
            return "Giày Asics";
        } else if (name.contains("under armour")) {
            return "Giày Under Armour";
        } else {
            return "Giày Khác";
        }
    }

    // Phương thức lấy sản phẩm Nike
    public List<ProductWithCategory> getNikeProducts() {
        List<ProductWithCategory> list = new ArrayList<>();
        String query = "SELECT p.*, c.cname FROM Product p " +
                      "INNER JOIN Category c ON p.cateID = c.cid " +
                      "WHERE p.name LIKE '%Nike%' " +
                      "ORDER BY p.id";
        try {
            conn = new DBContext().getConnection();
            ps = conn.prepareStatement(query);
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new ProductWithCategory(rs.getInt(1),
                        rs.getString(2),
                        rs.getString(3),
                        rs.getDouble(4),
                        rs.getString(5),
                        rs.getString(6),
                        rs.getString(9),
                        rs.getString(10),
                        rs.getString(11),
                        rs.getString(12),
                        rs.getString(13),
                        rs.getString(14),
                        rs.getString(15)));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // Phương thức lấy sản phẩm Adidas
    public List<ProductWithCategory> getAdidasProducts() {
        List<ProductWithCategory> list = new ArrayList<>();
        String query = "SELECT p.*, c.cname FROM Product p " +
                      "INNER JOIN Category c ON p.cateID = c.cid " +
                      "WHERE p.name LIKE '%Adidas%' " +
                      "ORDER BY p.id";
        try {
            conn = new DBContext().getConnection();
            ps = conn.prepareStatement(query);
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new ProductWithCategory(rs.getInt(1),
                        rs.getString(2),
                        rs.getString(3),
                        rs.getDouble(4),
                        rs.getString(5),
                        rs.getString(6),
                        rs.getString(9),
                        rs.getString(10),
                        rs.getString(11),
                        rs.getString(12),
                        rs.getString(13),
                        rs.getString(14),
                        rs.getString(15)));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // Phương thức lấy sản phẩm MLB
    public List<ProductWithCategory> getMLBProducts() {
        List<ProductWithCategory> list = new ArrayList<>();
        String query = "SELECT p.*, c.cname FROM Product p " +
                      "INNER JOIN Category c ON p.cateID = c.cid " +
                      "WHERE p.name LIKE '%MLB%' " +
                      "ORDER BY p.id";
        try {
            conn = new DBContext().getConnection();
            ps = conn.prepareStatement(query);
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new ProductWithCategory(rs.getInt(1),
                        rs.getString(2),
                        rs.getString(3),
                        rs.getDouble(4),
                        rs.getString(5),
                        rs.getString(6),
                        rs.getString(9),
                        rs.getString(10),
                        rs.getString(11),
                        rs.getString(12),
                        rs.getString(13),
                        rs.getString(14),
                        rs.getString(15)));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // Phương thức lấy sản phẩm Puma
    public List<ProductWithCategory> getPumaProducts() {
        List<ProductWithCategory> list = new ArrayList<>();
        String query = "SELECT p.*, c.cname FROM Product p " +
                      "INNER JOIN Category c ON p.cateID = c.cid " +
                      "WHERE p.name LIKE '%Puma%' " +
                      "ORDER BY p.id";
        try {
            conn = new DBContext().getConnection();
            ps = conn.prepareStatement(query);
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new ProductWithCategory(rs.getInt(1),
                        rs.getString(2),
                        rs.getString(3),
                        rs.getDouble(4),
                        rs.getString(5),
                        rs.getString(6),
                        rs.getString(9),
                        rs.getString(10),
                        rs.getString(11),
                        rs.getString(12),
                        rs.getString(13),
                        rs.getString(14),
                        rs.getString(15)));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // Phương thức lấy sản phẩm Fila
    public List<ProductWithCategory> getFilaProducts() {
        List<ProductWithCategory> list = new ArrayList<>();
        String query = "SELECT p.*, c.cname FROM Product p " +
                      "INNER JOIN Category c ON p.cateID = c.cid " +
                      "WHERE p.name LIKE '%Fila%' " +
                      "ORDER BY p.id";
        try {
            conn = new DBContext().getConnection();
            ps = conn.prepareStatement(query);
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new ProductWithCategory(rs.getInt(1),
                        rs.getString(2),
                        rs.getString(3),
                        rs.getDouble(4),
                        rs.getString(5),
                        rs.getString(6),
                        rs.getString(9),
                        rs.getString(10),
                        rs.getString(11),
                        rs.getString(12),
                        rs.getString(13),
                        rs.getString(14),
                        rs.getString(15)));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // Phương thức lấy sản phẩm New Balance
    public List<ProductWithCategory> getNewBalanceProducts() {
        List<ProductWithCategory> list = new ArrayList<>();
        String query = "SELECT p.*, c.cname FROM Product p " +
                      "INNER JOIN Category c ON p.cateID = c.cid " +
                      "WHERE p.name LIKE '%New Balance%' " +
                      "ORDER BY p.id";
        try {
            conn = new DBContext().getConnection();
            ps = conn.prepareStatement(query);
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new ProductWithCategory(rs.getInt(1),
                        rs.getString(2),
                        rs.getString(3),
                        rs.getDouble(4),
                        rs.getString(5),
                        rs.getString(6),
                        rs.getString(9),
                        rs.getString(10),
                        rs.getString(11),
                        rs.getString(12),
                        rs.getString(13),
                        rs.getString(14),
                        rs.getString(15)));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // Phương thức lấy sản phẩm khác
    public List<ProductWithCategory> getOtherProducts() {
        List<ProductWithCategory> list = new ArrayList<>();
        String query = "SELECT p.*, c.cname FROM Product p " +
                      "INNER JOIN Category c ON p.cateID = c.cid " +
                      "WHERE p.name NOT LIKE '%Nike%' " +
                      "AND p.name NOT LIKE '%Adidas%' " +
                      "AND p.name NOT LIKE '%MLB%' " +
                      "AND p.name NOT LIKE '%Puma%' " +
                      "AND p.name NOT LIKE '%Fila%' " +
                      "AND p.name NOT LIKE '%New Balance%' " +
                      "ORDER BY p.id";
        try {
            conn = new DBContext().getConnection();
            ps = conn.prepareStatement(query);
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new ProductWithCategory(rs.getInt(1),
                        rs.getString(2),
                        rs.getString(3),
                        rs.getDouble(4),
                        rs.getString(5),
                        rs.getString(6),
                        rs.getString(9),
                        rs.getString(10),
                        rs.getString(11),
                        rs.getString(12),
                        rs.getString(13),
                        rs.getString(14),
                        rs.getString(15)));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<ProductWithCategory> getProductWithCategoryByIndex(int indexPage) {
        List<ProductWithCategory> list = new ArrayList<>();
        String query = "SELECT p.*, c.cname FROM Product p " +
                      "INNER JOIN Category c ON p.cateID = c.cid " +
                      "ORDER BY c.cname, p.id " +
                      "OFFSET ? ROWS " +
                      "FETCH NEXT 9 ROWS ONLY";
        try {
            conn = new DBContext().getConnection();
            ps = conn.prepareStatement(query);
            ps.setInt(1, (indexPage - 1) * 9);
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new ProductWithCategory(rs.getInt(1),
                        rs.getString(2),
                        rs.getString(3),
                        rs.getDouble(4),
                        rs.getString(5),
                        rs.getString(6),
                        rs.getString(9),
                        rs.getString(10),
                        rs.getString(11),
                        rs.getString(12),
                        rs.getString(13),
                        rs.getString(14),
                        rs.getString(15))); // cname from Category table
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public void deleteProductWithData(int productID) throws SQLException {
        String[] queries = {
            "delete from QuantitySold where [productID] = ?",
            "delete from Review where [productID] = ?",
            "delete from Cart where [productID] = ?",
            "delete from InvoiceDetail where [productID] = ?",
            "delete from Product where [id] = ?"
        };
        try (Connection c = new DBContext().getConnection()) {
            if (c == null) {
                throw new SQLException("Khong the ket noi co so du lieu");
            }
            c.setAutoCommit(false);
            try {
                for (String q : queries) {
                    try (PreparedStatement p = c.prepareStatement(q)) {
                        p.setInt(1, productID);
                        p.executeUpdate();
                    } catch (SQLException ex) {
                        // Bo qua neu InvoiceDetail chua ton tai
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

    public int placeOrder(int accountID, String receiverName, String receiverPhone,
            String receiverEmail, String shippingAddress) throws SQLException {
        try (Connection c = new DBContext().getConnection()) {
            if (c == null) {
                throw new SQLException("Khong the ket noi co so du lieu");
            }
            c.setAutoCommit(false);
            try {
                List<OrderLine> lines = getCartLines(c, accountID);
                if (lines.isEmpty()) {
                    c.rollback();
                    return -1;
                }

                double totalMoney = 0;
                for (OrderLine line : lines) {
                    totalMoney += line.price * line.amount;
                }
                double totalMoneyVAT = totalMoney + totalMoney * 0.1;

                int maHD = insertInvoiceWithShipping(c, accountID, totalMoneyVAT, receiverName,
                        receiverPhone, receiverEmail, shippingAddress);

                for (OrderLine line : lines) {
                    addSellerSales(c, line.sellID, line.price * line.amount);
                    addQuantitySold(c, line.productID, line.amount);
                    insertInvoiceDetail(c, maHD, line.productID, line.amount, line.price, line.size);
                }
                addTotalSpending(c, accountID, totalMoneyVAT);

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
        ensureInvoiceDetailTable(conn);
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
                + "from Cart c inner join Product p on p.id = c.productID "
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
        String query = "select 1 from TotalSalesSpending where [userID] = ?";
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

    private void addQuantitySold(Connection conn, int productID, int amount) throws SQLException {
        String query = "if exists (select 1 from QuantitySold where [productID] = ?) "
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
