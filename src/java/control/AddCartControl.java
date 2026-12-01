/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */

package control;

import dao.CartDAO;
import dao.ProductDAO;
import entity.Account;
import entity.Cart;
import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

/**
 *
 * @author MY PC
 */
@WebServlet(name="AddCartControl", urlPatterns={"/addCart"})
public class AddCartControl extends HttpServlet {
   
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
        response.setContentType("text/html;charset=UTF-8");
        request.setCharacterEncoding("UTF-8"); 
        HttpSession session = request.getSession();
        Account a = (Account) session.getAttribute("acc");
        if(a == null) {
        	response.sendRedirect("login");
        	return;
        }
        int accountID = a.getId();
        String size = request.getParameter("size");
        try {
            int productID = Integer.parseInt(request.getParameter("pid"));
            int amount = Integer.parseInt(request.getParameter("quantity"));
            entity.Product product = productID < 1 ? null
                    : new ProductDAO().getProductByID(String.valueOf(productID));
            if (product == null) {
                response.sendError(404, "San pham khong ton tai");
                return;
            }
            String chosenSize = size == null ? "" : size.trim();
            new CartDAO().addItem(accountID, productID, amount, chosenSize);
            // Nut "Mua ngay" o DetailProduct: mon hang da vao gio, di thang toi buoc thanh toan
            if ("checkout".equals(request.getParameter("go"))) {
                response.sendRedirect("order");
                return;
            }
            session.setAttribute("flashMess", "Đã thêm " + product.getName()
                    + (chosenSize.isEmpty() ? "" : " (size " + chosenSize + ")") + " vào giỏ hàng.");
            response.sendRedirect("managerCart");
        } catch (IllegalArgumentException ex) {
            response.sendError(400, "So luong phai tu 1 den 999 va phai chon kich thuoc hop le.");
        } catch (java.sql.SQLException ex) {
            log("Khong the them vao gio hang", ex);
            response.sendError(500, "Khong the cap nhat gio hang. Vui long thu lai.");
        }
      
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
        response.sendError(HttpServletResponse.SC_METHOD_NOT_ALLOWED);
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
