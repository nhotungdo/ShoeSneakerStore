/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package control;

import dao.AccountDAO;
import java.io.IOException;
import java.sql.SQLException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 *
 * @author MY PC
 */
@WebServlet(name = "SignUpControl", urlPatterns = {"/signup"})
public class SignUpControl extends HttpServlet {

    /**
     * Xử lý dữ liệu đăng ký gửi lên bằng POST.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        String user = trim(request.getParameter("user"));
        String pass = request.getParameter("pass");
        String rePass = request.getParameter("repass");
        String email = trim(request.getParameter("email"));
        if (pass == null) {
            pass = "";
        }
        if (rePass == null) {
            rePass = "";
        }

        if (user.isEmpty() || pass.isEmpty() || email.isEmpty()) {
            showError(request, response, "Vui lòng nhập đầy đủ tên đăng nhập, mật khẩu và email!");
            return;
        }
        if (!pass.equals(rePass)) {
            showError(request, response, "Mật khẩu nhập lại không khớp!");
            return;
        }

        AccountDAO dao = new AccountDAO();
        if (dao.checkAccountExist(user) != null) {
            showError(request, response, "Tên đăng nhập đã tồn tại!");
            return;
        }

        try {
            dao.signup(user, pass, email);
        } catch (SQLException ex) {
            log("Dang ky that bai cho user " + user, ex);
            showError(request, response, "Đăng ký thất bại, vui lòng thử lại sau.");
            return;
        }

        request.setAttribute("mess", "Đăng ký thành công, hãy đăng nhập!");
        request.getRequestDispatcher("Login.jsp").forward(request, response);
    }

    private void showError(HttpServletRequest request, HttpServletResponse response, String message)
            throws ServletException, IOException {
        request.setAttribute("error", message);
        request.setAttribute("signupUser", trim(request.getParameter("user")));
        request.setAttribute("showSignup", true);
        request.getRequestDispatcher("Login.jsp").forward(request, response);
    }

    private void showForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("showSignup", true);
        request.getRequestDispatcher("Login.jsp").forward(request, response);
    }

    private String trim(String value) {
        return value == null ? "" : value.trim();
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        showForm(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
