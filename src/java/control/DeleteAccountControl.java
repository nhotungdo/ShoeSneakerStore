/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package control;

import dao.AccountDAO;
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
 * Xóa một tài khoản cùng toàn bộ dữ liệu liên quan. Toàn bộ việc xóa nằm trong
 * một transaction ở AccountDAO, nên chỉ báo thành công khi mọi bước đã commit.
 *
 * @author MY PC
 */
@WebServlet(name = "DeleteAccountControl", urlPatterns = {"/deleteAccount"})
public class DeleteAccountControl extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Account acc = RoleCheck.requireAdmin(request, response);
        if (acc == null) {
            return;
        }

        int targetID;
        try {
            targetID = Integer.parseInt(request.getParameter("id"));
        } catch (NumberFormatException ex) {
            showError(request, response, "ID tài khoản không hợp lệ!");
            return;
        }

        if (targetID == acc.getId()) {
            showError(request, response, "Không thể xóa tài khoản đang đăng nhập!");
            return;
        }

        try {
            new AccountDAO().deleteAccountWithData(targetID);
        } catch (SQLException ex) {
            log("Xoa tai khoan " + targetID + " that bai", ex);
            showError(request, response, "Xóa tài khoản thất bại, dữ liệu được giữ nguyên. "
                    + "Vui lòng kiểm tra ràng buộc dữ liệu rồi thử lại.");
            return;
        }

        showMessage(request, response, "Đã xóa tài khoản!");
    }

    private void showError(HttpServletRequest request, HttpServletResponse response, String message)
            throws ServletException, IOException {
        request.setAttribute("error", message);
        request.getRequestDispatcher("managerAccount").forward(request, response);
    }

    private void showMessage(HttpServletRequest request, HttpServletResponse response, String message)
            throws ServletException, IOException {
        request.setAttribute("mess", message);
        request.getRequestDispatcher("managerAccount").forward(request, response);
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
        processRequest(request, response);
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
