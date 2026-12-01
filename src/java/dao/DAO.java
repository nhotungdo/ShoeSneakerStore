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

/** Compatibility facade for existing servlets. New code should use the feature DAO directly. */
public class DAO {
    private final ProductDAO productDAO = new ProductDAO();
    private final AccountDAO accountDAO = new AccountDAO();
    private final CartDAO cartDAO = new CartDAO();
    private final InvoiceDAO invoiceDAO = new InvoiceDAO();
    private final ReviewDAO reviewDAO = new ReviewDAO();
    private final SupplierDAO supplierDAO = new SupplierDAO();
    private final StatisticsDAO statisticsDAO = new StatisticsDAO();
    private final CategoryDAO categoryDAO = new CategoryDAO();

    public void signup(String user, String pass, String email) throws SQLException {
        accountDAO.signup(user, pass, email);
    }

    public void deleteCartByAccountIDAndProductID(int accountID, int productID) {
        cartDAO.deleteCartByAccountIDAndProductID(accountID, productID);
    }

    public List<Product> getAllProduct() {
        return productDAO.getAllProduct();
    }

    public List<QuantitySold> getTop10SanPhamBanChay() {
        return statisticsDAO.getTop10SanPhamBanChay();
    }

    public List<Invoice> getAllInvoice() {
        return invoiceDAO.getAllInvoice();
    }

    public int countAllProductBySellID(int sell_ID) {
        return productDAO.countAllProductBySellID(sell_ID);
    }

    public int getSellIDByProductID(int productID) {
        return productDAO.getSellIDByProductID(productID);
    }

    public double totalMoneyDay(int day) {
        return invoiceDAO.totalMoneyDay(day);
    }

    public double totalMoneyMonth(int month) {
        return invoiceDAO.totalMoneyMonth(month);
    }

    public int countAllProduct() {
        return productDAO.countAllProduct();
    }

    public double sumAllInvoice() {
        return invoiceDAO.sumAllInvoice();
    }

    public int countAllReview() {
        return reviewDAO.countAllReview();
    }

    public int getCateIDByProductID(String id) {
        return productDAO.getCateIDByProductID(id);
    }

    public List<Account> getAllAccount() {
        return accountDAO.getAllAccount();
    }

    public List<Supplier> getAllSupplier() {
        return supplierDAO.getAllSupplier();
    }

    public List<TotalSalesSpending> getTop5KhachHang() {
        return statisticsDAO.getTop5KhachHang();
    }

    public List<TotalSalesSpending> getTop5NhanVien() {
        return statisticsDAO.getTop5NhanVien();
    }

    public List<Product> getTop3() {
        return productDAO.getTop3();
    }

    public List<Product> getProductByCID(String cid) {
        return productDAO.getProductByCID(cid);
    }

    public List<Product> getProductBySellIDAndIndex(int id, int indexPage) {
        return productDAO.getProductBySellIDAndIndex(id, indexPage);
    }

    public List<Product> getProductByIndex(int indexPage) {
        return productDAO.getProductByIndex(indexPage);
    }

    public List<Product> searchByName(String txtSearch) {
        return productDAO.searchByName(txtSearch);
    }

    public List<Invoice> searchByNgayXuat(String date) {
        return invoiceDAO.searchByNgayXuat(date);
    }

    public List<Product> searchPriceUnder100() {
        return productDAO.searchPriceUnder100();
    }

    public List<Product> searchPrice100To200() {
        return productDAO.searchPrice100To200();
    }

    public List<Product> searchColorWhite() {
        return productDAO.searchColorWhite();
    }

    public List<Product> searchColorBlack() {
        return productDAO.searchColorBlack();
    }

    public List<Product> searchColorGreen() {
        return productDAO.searchColorGreen();
    }

    public List<Product> searchColorGray() {
        return productDAO.searchColorGray();
    }

    public List<Product> searchByPriceMinToMax(String priceMin, String priceMax) {
        return productDAO.searchByPriceMinToMax(priceMin, priceMax);
    }

    public List<Product> searchPriceAbove200() {
        return productDAO.searchPriceAbove200();
    }

    public List<Product> getRelatedProduct(int cateIDProductDetail) {
        return productDAO.getRelatedProduct(cateIDProductDetail);
    }

    public List<Review> getAllReviewByProductID(String productId) {
        return reviewDAO.getAllReviewByProductID(productId);
    }

    public Product getProductByID(String id) {
        return productDAO.getProductByID(id);
    }

    public List<Cart> getCartByAccountID(int accountID) {
        return cartDAO.getCartByAccountID(accountID);
    }

    public Cart checkCartExist(int accountID, int productID) {
        return cartDAO.checkCartExist(accountID, productID);
    }

    public int checkAccountAdmin(int userID) {
        return accountDAO.checkAccountAdmin(userID);
    }

    public TotalSalesSpending checkTongChiTieuBanHangExist(int userID) {
        return statisticsDAO.checkTongChiTieuBanHangExist(userID);
    }

    public QuantitySold checkSoLuongDaBanExist(int productID) {
        return statisticsDAO.checkSoLuongDaBanExist(productID);
    }

    public List<Category> getAllCategory() {
        return categoryDAO.getAllCategory();
    }

    public Product getLast() {
        return productDAO.getLast();
    }

    public List<Product> get8Last() {
        return productDAO.get8Last();
    }

    public List<Product> get4NikeLast() {
        return productDAO.get4NikeLast();
    }

    public List<Product> get4NewBalanceLast() {
        return productDAO.get4NewBalanceLast();
    }

    public List<Product> get4PumaLast() {
        return productDAO.get4PumaLast();
    }

    public List<Product> get4GiayKhacLast() {
        return productDAO.get4GiayKhacLast();
    }

    public List<Product> get4MLBLast() {
        return productDAO.get4MLBLast();
    }

    public List<Product> get4AdidasLast() {
        return productDAO.get4AdidasLast();
    }

    public Account login(String user, String pass) {
        return accountDAO.login(user, pass);
    }

    public Account checkAccountExist(String user) {
        return accountDAO.checkAccountExist(user);
    }

    public Account checkAccountExistByUsernameAndEmail(String username, String email) {
        return accountDAO.checkAccountExistByUsernameAndEmail(username, email);
    }

    public Review getNewReview(int accountID, int productID) {
        return reviewDAO.getNewReview(accountID, productID);
    }

    public void singup(String user, String pass, String email) {
        accountDAO.singup(user, pass, email);
    }

    public void deleteInvoiceByAccountId(String id) {
        invoiceDAO.deleteInvoiceByAccountId(id);
    }

    public void deleteTongChiTieuBanHangByUserID(String id) {
        statisticsDAO.deleteTongChiTieuBanHangByUserID(id);
    }

    public void deleteProduct(String pid) {
        productDAO.deleteProduct(pid);
    }

    public void deleteProductBySellID(String id) {
        productDAO.deleteProductBySellID(id);
    }

    public void deleteCartByAccountID(int accountID) {
        cartDAO.deleteCartByAccountID(accountID);
    }

    public void deleteCartByProductID(String productID) {
        cartDAO.deleteCartByProductID(productID);
    }

    public void deleteSoLuongDaBanByProductID(String productID) {
        statisticsDAO.deleteSoLuongDaBanByProductID(productID);
    }

    public void deleteReviewByProductID(String productID) {
        reviewDAO.deleteReviewByProductID(productID);
    }

    public void deleteReviewByAccountID(String id) {
        reviewDAO.deleteReviewByAccountID(id);
    }

    public void deleteAccount(String id) {
        accountDAO.deleteAccount(id);
    }

    public void deleteSupplier(String idSupplier) {
        supplierDAO.deleteSupplier(idSupplier);
    }

    public void deleteCart(int productID) {
        cartDAO.deleteCart(productID);
    }

    public void insertProduct(String name, String image, String price,
            String title, String description, String category, int sid, String model, String color, String delivery, String image2, String image3, String image4) {
        productDAO.insertProduct(name, image, price, title, description, category, sid, model, color, delivery, image2, image3, image4);
    }

    public void insertAccount(String user, String pass, String isSell,
            String isAdmin, String email) {
        accountDAO.insertAccount(user, pass, isSell, isAdmin, email);
    }

    public void insertTongChiTieuBanHang(int userID, double tongChiTieu, double tongBanHang) {
        statisticsDAO.insertTongChiTieuBanHang(userID, tongChiTieu, tongBanHang);
    }

    public void insertSoLuongDaBan(int productID, int quantity) {
        statisticsDAO.insertSoLuongDaBan(productID, quantity);
    }

    public void insertSupplier(String nameSupplier, String phoneSupplier, String emailSupplier, String addressSupplier, String cateID) {
        supplierDAO.insertSupplier(nameSupplier, phoneSupplier, emailSupplier, addressSupplier, cateID);
    }

    public void insertReview(int accountID, int productID, String contentReview) {
        reviewDAO.insertReview(accountID, productID, contentReview);
    }

    public void insertInvoice(int accountID, double total) {
        invoiceDAO.insertInvoice(accountID, total);
    }

    public void insertCart(int accountID, int productID, int amount, String size) {
        cartDAO.insertCart(accountID, productID, amount, size);
    }

    public void editProduct(String pname, String pimage, String pprice, String ptitle, String pdescription, String pcategory,
            String pmodel, String pcolor,
            String pdelivery, String pimage2, String pimage3, String pimage4, String pid) {
        productDAO.editProduct(pname, pimage, pprice, ptitle, pdescription, pcategory, pmodel, pcolor, pdelivery, pimage2, pimage3, pimage4, pid);
    }

    public void editProfile(String username, String password, String email, int uID) {
        accountDAO.editProfile(username, password, email, uID);
    }

    public void editTongChiTieu(int accountID, double totalMoneyVAT) {
        statisticsDAO.editTongChiTieu(accountID, totalMoneyVAT);
    }

    public void editSoLuongDaBan(int productID, int soLuongBanThem) {
        statisticsDAO.editSoLuongDaBan(productID, soLuongBanThem);
    }

    public void editTongBanHang(int sell_ID, double tongTienBanHangThem) {
        statisticsDAO.editTongBanHang(sell_ID, tongTienBanHangThem);
    }

    public void editAmountAndSizeCart(int accountID, int productID, int amount, String size) {
        cartDAO.editAmountAndSizeCart(accountID, productID, amount, size);
    }

    public void editAmountCart(int accountID, int productID, int amount) {
        cartDAO.editAmountCart(accountID, productID, amount);
    }

    public List<Invoice> getInvoicesByUserAccount(int accountID) {
        return invoiceDAO.getInvoicesByUserAccount(accountID);
    }

    public List<ProductWithCategory> getAllProductWithCategory() {
        return productDAO.getAllProductWithCategory();
    }

    public Map<String, List<ProductWithCategory>> getProductsGroupedByCategory() {
        return productDAO.getProductsGroupedByCategory();
    }

    public List<ProductWithCategory> getNikeProducts() {
        return productDAO.getNikeProducts();
    }

    public List<ProductWithCategory> getAdidasProducts() {
        return productDAO.getAdidasProducts();
    }

    public List<ProductWithCategory> getMLBProducts() {
        return productDAO.getMLBProducts();
    }

    public List<ProductWithCategory> getPumaProducts() {
        return productDAO.getPumaProducts();
    }

    public List<ProductWithCategory> getFilaProducts() {
        return productDAO.getFilaProducts();
    }

    public List<ProductWithCategory> getNewBalanceProducts() {
        return productDAO.getNewBalanceProducts();
    }

    public List<ProductWithCategory> getOtherProducts() {
        return productDAO.getOtherProducts();
    }

    public List<ProductWithCategory> getProductWithCategoryByIndex(int indexPage) {
        return productDAO.getProductWithCategoryByIndex(indexPage);
    }

    public void deleteProductWithData(int productID) throws SQLException {
        productDAO.deleteProductWithData(productID);
    }

    public void deleteAccountWithData(int accountID) throws SQLException {
        accountDAO.deleteAccountWithData(accountID);
    }

    public int placeOrder(int accountID, String receiverName, String receiverPhone,
            String receiverEmail, String shippingAddress) throws SQLException {
        return invoiceDAO.placeOrder(accountID, receiverName, receiverPhone, receiverEmail, shippingAddress);
    }

    public int placeOrder(int accountID, String receiverName, String receiverPhone,
            String receiverEmail, String shippingAddress, String expectedFingerprint) throws SQLException {
        return invoiceDAO.placeOrder(accountID, receiverName, receiverPhone, receiverEmail, shippingAddress,
                expectedFingerprint);
    }

    public List<InvoiceDetail> getInvoiceDetailsByInvoiceID(int maHD) {
        return invoiceDAO.getInvoiceDetailsByInvoiceID(maHD);
    }
}
