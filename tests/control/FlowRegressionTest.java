package control;

import context.DBContext;
import dao.*;
import entity.*;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.*;
import java.lang.reflect.Proxy;
import java.nio.file.*;
import java.sql.*;
import java.util.*;
import java.util.concurrent.*;

/** Standalone integration checks. Uses and drops only a NEW ShoeStoreFlowTest_* database. */
public class FlowRegressionTest {
    private static int checks;
    private static Account buyer, other, admin;

    public static void main(String[] args) throws Exception {
        String url = System.getenv("DB_URL");
        if (url == null || !url.matches("(?i).*databaseName=ShoeStoreFlowTest_[A-Za-z0-9_]+;.*")) {
            throw new IllegalArgumentException("DB_URL must target a new ShoeStoreFlowTest_* database");
        }
        String database = url.replaceFirst("(?i).*databaseName=([^;]+);.*", "$1");
        String master = url.replaceFirst("(?i)databaseName=[^;]+", "databaseName=master");
        Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
        String user = Optional.ofNullable(System.getenv("DB_USER")).orElse("sa");
        String password = Optional.ofNullable(System.getenv("DB_PASSWORD")).orElse("123");
        try (Connection root = DriverManager.getConnection(master, user, password)) {
            try (PreparedStatement p = root.prepareStatement("select db_id(?)")) {
                p.setString(1, database);
                try (ResultSet r = p.executeQuery()) {
                    r.next();
                    if (r.getObject(1) != null) throw new IllegalStateException("Test database already exists; refusing to reuse it");
                }
            }
            root.createStatement().execute("CREATE DATABASE [" + database + "]");
            try {
                String schema = Files.readString(Path.of("database/create_database.sql"))
                        .split("-- Run after creating the schema\\.")[0];
                executeScript(schema.replace("ShoeStoreDBMS", database));
                fixture();
                cartAndMigration(database);
                ordersAndInvoices();
                reviewsAndProfile();
                navigationAndSearch();
                System.out.println("PASS: " + checks + " regression checks");
            } finally {
                root.createStatement().execute("ALTER DATABASE [" + database + "] SET SINGLE_USER WITH ROLLBACK IMMEDIATE");
                root.createStatement().execute("DROP DATABASE [" + database + "]");
            }
        }
    }

    private static void fixture() throws Exception {
        sql("insert Account([user],pass,isSell,isAdmin,email) values"
                + "('seller','pass',1,0,'seller@example.com'),('buyer','pass',0,0,'buyer@example.com'),"
                + "('other','pass',0,0,'other@example.com'),('admin','pass',0,1,'admin@example.com')");
        sql("insert Category(cname) values('Test')");
        for (int i = 1; i <= 12; i++) {
            sql("insert Product(name,price,cateID,sell_ID) values('Product " + i + "',100,1,1)");
        }
        buyer = new AccountDAO().login("buyer", "pass");
        other = new AccountDAO().login("other", "pass");
        admin = new AccountDAO().login("admin", "pass");
        check(buyer != null && other != null && admin != null, "fixture login");
    }

    private static void cartAndMigration(String database) throws Exception {
        CartDAO cart = new CartDAO();
        cart.addItem(buyer.getId(), 1, 1, "small");
        sql("alter table Cart drop constraint UQ_Cart_Account_Product_Size");
        sql("alter table Cart add constraint UQ_Cart_Account_Product unique(accountID,productID)");
        String migration = Files.readString(Path.of("database/migrate_cart_sizes.sql")).replace("ShoeStoreDBMS", database);
        executeScript(migration);
        executeScript(migration);
        cart.addItem(buyer.getId(), 1, 2, "medium");
        cart.addItem(buyer.getId(), 1, 2, "small");
        check(number("select count(*) from Cart") == 2, "different sizes remain separate; migration is repeatable");
        int small = (int) number("select maCart from Cart where size='small'");
        check(number("select amount from Cart where size='small'") == 3, "same size quantities merge");
        check(!cart.changeQuantity(other.getId(), small, 1), "cannot edit another account's cart");
        check(!cart.removeItem(other.getId(), small), "cannot delete another account's cart");
        check(cart.changeQuantity(buyer.getId(), small, -1), "decrement selected cart row");
        check(number("select amount from Cart where size='medium'") == 2, "other size untouched");
        cart.changeQuantity(buyer.getId(), small, -1);
        check(!cart.changeQuantity(buyer.getId(), small, -1), "minimum quantity is one");
        sql("update Cart set amount=999 where maCart=" + small);
        check(!cart.changeQuantity(buyer.getId(), small, 1), "maximum quantity is 999");
        try { cart.addItem(buyer.getId(), 1, 0, "small"); throw new AssertionError("zero accepted"); }
        catch (IllegalArgumentException expected) { checks++; }
        try { cart.addItem(buyer.getId(), 1, 1, "small"); throw new AssertionError("overflow accepted"); }
        catch (IllegalArgumentException expected) { checks++; }
        check(number("select amount from Cart where maCart=" + small) == 999, "failed add rolls back");
        Exchange invalid = new Exchange(buyer).param("pid", "1").param("quantity", "-1").param("size", "small");
        ready(new AddCartControl()).doPost(invalid.request, invalid.response);
        check(invalid.status == 400, "negative add rejected by endpoint");
        Exchange mutationGet = new Exchange(buyer);
        ready(new AddAmountCartControl()).doGet(mutationGet.request, mutationGet.response);
        check(mutationGet.status == 405, "GET cannot mutate cart");
        sql("update Cart set amount=2 where maCart=" + small);
        Exchange increment = new Exchange(buyer).param("cartID", String.valueOf(small)).param("amount", "900");
        ready(new AddAmountCartControl()).doPost(increment.request, increment.response);
        check(number("select amount from Cart where maCart=" + small) == 3, "endpoint ignores stale/client supplied quantity");
        check("managerCart".equals(increment.redirect), "cart uses redirect after mutation");
        cart.removeItem(buyer.getId(), small);
        check(number("select count(*) from Cart") == 1, "deleting a size preserves other size");
    }

    private static void ordersAndInvoices() throws Exception {
        InvoiceDAO invoices = new InvoiceDAO();
        Exchange get = new Exchange(buyer);
        ready(new OrderControl()).doGet(get.request, get.response);
        check(number("select count(*) from Invoice") == 0 && "Order.jsp".equals(get.forward), "GET order is read-only");
        Exchange invalid = new Exchange(buyer).param("name", "Buyer").param("phoneNumber", "abc")
                .param("email", "invalid").param("deliveryAddress", "Test street");
        ready(new OrderControl()).doPost(invalid.request, invalid.response);
        check(invalid.attributes.containsKey("error") && number("select count(*) from Invoice") == 0, "invalid shipping cannot create invoice");
        int invoice = invoices.placeOrder(buyer.getId(), "Buyer", "0901234567", "buyer@example.com", "Test street");
        check(invoice > 0 && number("select count(*) from Cart") == 0, "checkout creates invoice and clears cart");
        check(Math.abs(number("select total from Invoice where maHD=" + invoice) - 220) < .001, "invoice total includes 10 percent VAT");
        check(number("select amount from InvoiceDetail where maHD=" + invoice) == 2, "invoice keeps item quantity");
        check(number("select TotalSales from TotalSalesSpending where userID=1") == 200, "seller sales updated");
        check(number("select TotalSpending from TotalSalesSpending where userID=" + buyer.getId()) == 220, "buyer spending updated");
        check(invoices.placeOrder(buyer.getId(), "Buyer", "0901234567", "buyer@example.com", "Test street") == -1, "repeated checkout cannot create duplicate");
        Exchange own = new Exchange(buyer).param("action", "detail").param("maHD", "" + invoice);
        ready(new InvoiceDetailsControl()).doGet(own.request, own.response);
        check(own.status == 200 && own.body.toString().contains("Product 1"), "owner can view invoice items");
        Exchange foreign = new Exchange(other).param("action", "detail").param("maHD", "" + invoice);
        ready(new InvoiceDetailsControl()).doGet(foreign.request, foreign.response);
        check(foreign.status == 404 && !foreign.body.toString().contains("Product 1"), "other user cannot read invoice items");
        Exchange management = new Exchange(admin).param("action", "detail").param("maHD", "" + invoice);
        ready(new InvoiceDetailsControl()).doGet(management.request, management.response);
        check(management.status == 200 && management.body.toString().contains("Product 1"), "admin can view invoice from management");

        new CartDAO().addItem(buyer.getId(), 2, 1, "large");
        sql("CREATE TRIGGER reject_test_detail ON InvoiceDetail AFTER INSERT AS THROW 50001, 'Forced test failure', 1");
        try { invoices.placeOrder(buyer.getId(), "Buyer", "0901234567", "buyer@example.com", "Test street"); throw new AssertionError("failure not propagated"); }
        catch (SQLException expected) { checks++; }
        check(number("select count(*) from Invoice") == 1 && number("select count(*) from Cart") == 1,
                "failed checkout preserves cart and rolls back invoice");
        check(number("select TotalSales from TotalSalesSpending where userID=1") == 200, "failed checkout rolls back statistics");
        sql("DROP TRIGGER reject_test_detail");
        ExecutorService pool = Executors.newFixedThreadPool(2);
        CountDownLatch start = new CountDownLatch(1);
        try {
            Callable<Integer> checkout = () -> { start.await(); return new InvoiceDAO().placeOrder(buyer.getId(), "Buyer", "0901234567", "buyer@example.com", "Test street"); };
            Future<Integer> first = pool.submit(checkout), second = pool.submit(checkout);
            start.countDown();
            int a = first.get(20, TimeUnit.SECONDS), b = second.get(20, TimeUnit.SECONDS);
            check((a > 0 && b == -1) || (b > 0 && a == -1), "concurrent checkout creates exactly one invoice");
        } finally { pool.shutdownNow(); }
    }

    private static void reviewsAndProfile() throws Exception {
        Exchange guest = new Exchange(null).param("productID", "1").param("contentReview", "Review");
        ready(new AddReviewControl()).doPost(guest.request, guest.response);
        check(guest.status == 401, "AJAX guest review returns 401 instead of login page HTML");
        Exchange unpurchased = new Exchange(other).param("productID", "1").param("contentReview", "Review");
        ready(new AddReviewControl()).doPost(unpurchased.request, unpurchased.response);
        check(unpurchased.status == 403, "unbought product review rejected");
        Exchange review = new Exchange(buyer).param("productID", "1").param("contentReview", "<script>alert('x')</script>");
        ready(new AddReviewControl()).doPost(review.request, review.response);
        check(review.status == 200 && review.body.toString().contains("&lt;script&gt;")
                && !review.body.toString().contains("<script>"), "review saved and rendered safely without maReview column");
        check(number("select count(*) from Review") == 1, "review persisted exactly once");
        Exchange duplicate = new Exchange(buyer).param("username", "other").param("password", "pass").param("email", "buyer@example.com");
        ready(new EditProfileControl()).doPost(duplicate.request, duplicate.response);
        check(duplicate.attributes.containsKey("error") && "buyer".equals(buyer.getUser()), "duplicate profile username leaves session untouched");
        Exchange failure = new Exchange(buyer).param("username", "x".repeat(101)).param("password", "pass").param("email", "buyer@example.com");
        ready(new EditProfileControl()).doPost(failure.request, failure.response);
        check(failure.attributes.containsKey("error") && "buyer".equals(buyer.getUser()), "database write failure does not report success or mutate session");
        Exchange valid = new Exchange(buyer).param("username", "buyer_updated").param("password", "newpass").param("email", "updated@example.com");
        ready(new EditProfileControl()).doPost(valid.request, valid.response);
        check(valid.attributes.containsKey("mess") && new AccountDAO().login("buyer_updated", "newpass") != null
                && "buyer_updated".equals(buyer.getUser()), "successful profile persists and updates session");
    }

    private static void navigationAndSearch() throws Exception {
        Exchange manager = new Exchange(admin).param("index", "99999");
        ready(new ManagerControl()).doGet(manager.request, manager.response);
        check(manager.attributes.get("endPage").equals(2) && manager.attributes.get("tag").equals(2)
                && ((List<?>) manager.attributes.get("listP")).size() == 3, "admin pagination matches nine-row query and clamps page");
        Exchange shop = new Exchange(null).param("index", "bad");
        ready(new ShopControl()).doGet(shop.request, shop.response);
        check(shop.attributes.get("tag").equals(1), "malformed shop page defaults safely");
        Exchange missing = new Exchange(null).param("pid", "999999");
        ready(new DetailControl()).doGet(missing.request, missing.response);
        check(missing.status == 404, "missing product does not render broken details");
        Exchange date = new Exchange(admin).param("date", "' OR 1=1--");
        ready(new SearchByAjaxHoaDon()).doGet(date.request, date.response);
        check(date.status == 400, "invalid invoice date is rejected");
        Exchange reset = new Exchange(admin).param("date", "");
        ready(new SearchByAjaxHoaDon()).doGet(reset.request, reset.response);
        check(reset.body.toString().contains("viewDetail("), "clearing date filter restores invoices");
        sql("insert Product(name,price) values('Nullable product',50)");
        Product nullable = new ProductDAO().getProductByID("13");
        check(nullable != null && nullable.getCateID() == null && nullable.getSellID() == null,
                "legacy driver reads nullable category and seller IDs");
        sql("insert Supplier(nameSupplier) values('Nullable supplier')");
        check(new SupplierDAO().getAllSupplier().size() == 1, "legacy driver reads supplier without category");
        sql("update Product set color=N'Đỏ đen' where id=1");
        Exchange red = new Exchange(null).param("color", "red");
        ready(new SearchColorControl()).doGet(red.request, red.response);
        check(red.status == 200 && red.body.toString().contains("Product 1"), "color swatch matches Vietnamese composite colors");
        Exchange blue = new Exchange(null).param("color", "blue");
        ready(new SearchColorControl()).doGet(blue.request, blue.response);
        check(blue.status == 200 && blue.body.toString().contains("Không có sản phẩm"), "color without products has empty state");
        Exchange invalidColor = new Exchange(null).param("color", "invalid");
        ready(new SearchColorControl()).doGet(invalidColor.request, invalidColor.response);
        check(invalidColor.status == 400, "unknown color rejected");
    }

    private static void executeScript(String script) throws Exception {
        try (Connection c = new DBContext().getConnection(); Statement s = c.createStatement()) {
            for (String batch : script.split("(?im)^GO\\s*$")) if (!batch.isBlank()) s.execute(batch);
        }
    }
    private static void sql(String query) throws Exception {
        try (Connection c = new DBContext().getConnection(); Statement s = c.createStatement()) { s.execute(query); }
    }
    private static double number(String query) throws Exception {
        try (Connection c = new DBContext().getConnection(); Statement s = c.createStatement(); ResultSet r = s.executeQuery(query)) {
            r.next(); return r.getDouble(1);
        }
    }
    private static void check(boolean condition, String description) {
        if (!condition) throw new AssertionError(description);
        checks++; System.out.println("OK " + description);
    }
    private static <T> T proxy(Class<T> type, java.lang.reflect.InvocationHandler handler) {
        return type.cast(Proxy.newProxyInstance(type.getClassLoader(), new Class<?>[]{type}, handler));
    }
    private static Object defaultValue(Class<?> type) {
        if (type == boolean.class) return false;
        if (type == int.class) return 0;
        if (type == long.class) return 0L;
        return null;
    }
    private static <T extends HttpServlet> T ready(T servlet) throws Exception {
        ServletContext context = proxy(ServletContext.class, (p, m, a) -> defaultValue(m.getReturnType()));
        servlet.init(proxy(ServletConfig.class, (p, m, a) -> m.getName().equals("getServletContext") ? context : null));
        return servlet;
    }

    private static class Exchange {
        final Map<String, String> params = new HashMap<>();
        final Map<String, Object> attributes = new HashMap<>(), sessionAttributes = new HashMap<>();
        final StringWriter body = new StringWriter();
        int status = 200;
        String redirect, forward;
        final HttpServletRequest request;
        final HttpServletResponse response;
        Exchange(Account account) {
            if (account != null) sessionAttributes.put("acc", account);
            HttpSession session = proxy(HttpSession.class, (p, m, a) -> {
                if (m.getName().equals("getAttribute")) return sessionAttributes.get(a[0]);
                if (m.getName().equals("setAttribute")) sessionAttributes.put((String) a[0], a[1]);
                return defaultValue(m.getReturnType());
            });
            request = proxy(HttpServletRequest.class, (p, m, a) -> {
                switch (m.getName()) {
                    case "getParameter": return params.get(a[0]);
                    case "getAttribute": return attributes.get(a[0]);
                    case "setAttribute": attributes.put((String) a[0], a[1]); return null;
                    case "getSession": return session;
                    case "getRequestDispatcher":
                        String path = (String) a[0];
                        return proxy(RequestDispatcher.class, (d, method, values) -> { forward = path; return null; });
                    default: return defaultValue(m.getReturnType());
                }
            });
            response = proxy(HttpServletResponse.class, (p, m, a) -> {
                switch (m.getName()) {
                    case "sendError": status = (Integer) a[0]; return null;
                    case "sendRedirect": status = 302; redirect = (String) a[0]; return null;
                    case "getWriter": return new PrintWriter(body, true);
                    default: return defaultValue(m.getReturnType());
                }
            });
        }
        Exchange param(String name, String value) { params.put(name, value); return this; }
    }
}
