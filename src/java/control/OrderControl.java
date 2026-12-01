/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package control;

import dao.CartDAO;
import dao.CheckoutException;
import dao.DAO;
import entity.Account;
import entity.Cart;
import entity.CheckoutSummary;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

/**
 * Luồng đặt hàng:
 * - GET /order: hiển thị form thông tin giao hàng kèm tóm tắt giỏ, không ghi dữ liệu.
 * - POST /order với action=checkout (nút ở Cart.jsp) hoặc từ nút "Mua ngay" của
 *   DetailProduct: chỉ mở form.
 * - POST /order kèm thông tin giao hàng: tạo hóa đơn + cập nhật doanh thu + xóa giỏ
 *   trong cùng một transaction (InvoiceDAO), rồi redirect sang /invoiceDetail kèm
 *   thông báo đặt hàng thành công.
 *
 * Form gửi kèm "cartFingerprint" của giỏ tại thời điểm xem trang: nếu giỏ hoặc giá
 * thay đổi ở tab khác, đơn không được tạo và người dùng được yêu cầu xác nhận lại.
 *
 * @author MY PC
 */
@WebServlet(name = "OrderControl", urlPatterns = {"/order"})
public class OrderControl extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Account a = getLoggedAccount(request);
        if (a == null) {
            response.sendRedirect("login");
            return;
        }
        showOrderForm(request, response, a);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        Account a = getLoggedAccount(request);
        if (a == null) {
            response.sendRedirect("login");
            return;
        }

        // Nút "Checkout" ở Cart.jsp chỉ mở form, chưa tạo hóa đơn
        if ("checkout".equals(request.getParameter("action"))) {
            showOrderForm(request, response, a);
            return;
        }

        String name = trim(request.getParameter("name"));
        String phone = trim(request.getParameter("phoneNumber"));
        String email = trim(request.getParameter("email"));
        String address = trim(request.getParameter("deliveryAddress"));
        String payment = "QR".equals(request.getParameter("paymentMethod")) ? "QR" : "COD";

        if (name.isEmpty() || name.length() > 100 || address.isEmpty() || address.length() > 255
                || !phone.matches("\\+?[0-9 ()-]{8,20}") || email.length() > 150
                || !email.matches("^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$")) {
            request.setAttribute("error", "Vui lòng nhập họ tên, số điện thoại, email và địa chỉ giao hàng hợp lệ.");
            showOrderForm(request, response, a);
            return;
        }

        String fingerprint = trim(request.getParameter("cartFingerprint"));
        try {
            int maHD = new DAO().placeOrder(a.getId(), name, phone, email, address,
                    fingerprint.isEmpty() ? null : fingerprint);
            if (maHD < 0) {
                request.getSession().setAttribute("flashError", "Giỏ hàng của bạn đang trống.");
                response.sendRedirect("managerCart");
                return;
            }
            HttpSession session = request.getSession();
            session.setAttribute("flashOrderSuccess", maHD);
            session.setAttribute("flashPaymentMethod", payment);
            // Chuyển hướng sau POST để refresh không tạo lại hóa đơn
            response.sendRedirect("invoiceDetail");
        } catch (CheckoutException ex) {
            // Giỏ hoặc giá đã thay đổi giữa lúc mở form và lúc bấm đặt hàng
            request.setAttribute("error", ex.getMessage());
            showOrderForm(request, response, a);
        } catch (SQLException ex) {
            log("Dat hang that bai cho account " + a.getId(), ex);
            request.setAttribute("error", "Đặt hàng thất bại, vui lòng thử lại sau.");
            showOrderForm(request, response, a);
        }
    }

    private Account getLoggedAccount(HttpServletRequest request) {
        HttpSession session = request.getSession();
        return (Account) session.getAttribute("acc");
    }

    /**
     * Nạp giỏ + tiền + fingerprint rồi forward sang Order.jsp. Nếu giỏ trống hoặc có
     * sản phẩm không còn khả dụng thì đưa người dùng về giỏ hàng kèm thông báo.
     *
     * @return false khi đã redirect (caller không được forward nữa)
     */
    private boolean showOrderForm(HttpServletRequest request, HttpServletResponse response, Account a)
            throws ServletException, IOException {
        DAO dao = new DAO();
        List<Cart> cart = dao.getCartByAccountID(a.getId());
        if (cart.isEmpty()) {
            request.getSession().setAttribute("flashError", "Giỏ hàng của bạn đang trống.");
            response.sendRedirect("managerCart");
            return false;
        }
        try {
            CheckoutSummary summary = new CartDAO().getCheckoutSummary(a.getId());
            request.setAttribute("listCart", cart);
            request.setAttribute("listProduct", dao.getAllProduct());
            request.setAttribute("totalMoney", summary.getSubtotal().doubleValue());
            request.setAttribute("vatMoney", summary.getVat().doubleValue());
            request.setAttribute("totalMoneyVAT", summary.getTotal().doubleValue());
            request.setAttribute("cartFingerprint", summary.getFingerprint());
            request.getRequestDispatcher("Order.jsp").forward(request, response);
            return true;
        } catch (CheckoutException ex) {
            request.getSession().setAttribute("flashError", ex.getMessage());
            response.sendRedirect("managerCart");
            return false;
        } catch (SQLException ex) {
            log("Khong the doc gio hang cua account " + a.getId(), ex);
            request.getSession().setAttribute("flashError", "Không thể tải giỏ hàng. Vui lòng thử lại sau.");
            response.sendRedirect("managerCart");
            return false;
        }
    }

    private String trim(String value) {
        return value == null ? "" : value.trim();
    }

    @Override
    public String getServletInfo() {
        return "Xu ly dat hang";
    }
}
