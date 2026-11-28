/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package control;

import entity.Account;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

/**
 * Kiểm tra vai trò của tài khoản đang đăng nhập trước khi vào các trang quản lý.
 * Mỗi servlet gọi một trong hai hàm ở đầu processRequest và dừng lại khi nhận
 * về null (lúc đó đã chuyển hướng về trang đăng nhập hoặc trả về lỗi 403).
 *
 * @author MY PC
 */
public final class RoleCheck {

    private RoleCheck() {
    }

    /**
     * Khu vực quản lý sản phẩm: người bán (isSell = 1) hoặc admin.
     *
     * @return tài khoản đang đăng nhập, hoặc null nếu không được phép
     */
    public static Account requireSeller(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        Account acc = getLoggedAccount(request);
        if (acc == null) {
            response.sendRedirect("login");
            return null;
        }
        if (acc.getIsSell() != 1 && acc.getIsAdmin() != 1) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Ban khong co quyen truy cap trang nay.");
            return null;
        }
        return acc;
    }

    /**
     * Khu vực quản trị: chỉ tài khoản admin (isAdmin = 1).
     *
     * @return tài khoản đang đăng nhập, hoặc null nếu không được phép
     */
    public static Account requireAdmin(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        Account acc = getLoggedAccount(request);
        if (acc == null) {
            response.sendRedirect("login");
            return null;
        }
        if (acc.getIsAdmin() != 1) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Chi quan tri vien duoc truy cap trang nay.");
            return null;
        }
        return acc;
    }

    private static Account getLoggedAccount(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        return session == null ? null : (Account) session.getAttribute("acc");
    }
}
