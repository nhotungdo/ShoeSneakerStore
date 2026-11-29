/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package control;

import dao.DAO;
import entity.Account;
import java.io.IOException;
import java.sql.SQLException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

/**
 * Luồng đặt hàng:
 * - GET /order: chỉ hiển thị form thông tin giao hàng, không ghi dữ liệu.
 * - POST /order với action=checkout (nút Checkout ở Cart.jsp): hiển thị form.
 * - POST /order kèm thông tin giao hàng: tạo hóa đơn + cập nhật doanh thu + xóa giỏ
 *   trong cùng một transaction.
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

        if (name.isEmpty() || name.length() > 100 || address.isEmpty() || address.length() > 255
                || !phone.matches("\\+?[0-9 ()-]{8,20}") || email.length() > 150
                || !email.matches("^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$")) {
            request.setAttribute("error", "Vui lòng nhập họ tên, số điện thoại, email và địa chỉ giao hàng hợp lệ.");
            request.getRequestDispatcher("Order.jsp").forward(request, response);
            return;
        }

        try {
            int maHD = new DAO().placeOrder(a.getId(), name, phone, email, address);
            if (maHD < 0) {
                request.setAttribute("error", "Giỏ hàng của bạn đang trống.");
                request.getRequestDispatcher("Order.jsp").forward(request, response);
                return;
            }
            // Chuyển hướng sau POST để refresh không tạo lại hóa đơn
            response.sendRedirect("invoiceDetail");
        } catch (SQLException ex) {
            log("Dat hang that bai cho account " + a.getId(), ex);
            request.setAttribute("error", "Đặt hàng thất bại, vui lòng thử lại sau.");
            request.getRequestDispatcher("Order.jsp").forward(request, response);
        }
    }

    private Account getLoggedAccount(HttpServletRequest request) {
        HttpSession session = request.getSession();
        return (Account) session.getAttribute("acc");
    }

    private void showOrderForm(HttpServletRequest request, HttpServletResponse response, Account a)
            throws ServletException, IOException {
        DAO dao = new DAO();
        java.util.List<entity.Cart> cart = dao.getCartByAccountID(a.getId());
        if (cart.isEmpty()) {
            request.setAttribute("error", "Giỏ hàng của bạn đang trống.");
        } else {
            java.util.List<entity.Product> listProduct = dao.getAllProduct();
            double totalMoney = 0;
            for (entity.Cart c : cart) {
                for (entity.Product p : listProduct) {
                    if (c.getProductID() == p.getId()) {
                        totalMoney += p.getPrice() * c.getAmount();
                    }
                }
            }
            double totalMoneyVAT = totalMoney * 1.1;
            request.setAttribute("listCart", cart);
            request.setAttribute("listProduct", listProduct);
            request.setAttribute("totalMoney", totalMoney);
            request.setAttribute("totalMoneyVAT", totalMoneyVAT);
        }
        request.getRequestDispatcher("Order.jsp").forward(request, response);
    }

    private String trim(String value) {
        return value == null ? "" : value.trim();
    }

    @Override
    public String getServletInfo() {
        return "Xu ly dat hang";
    }
}
