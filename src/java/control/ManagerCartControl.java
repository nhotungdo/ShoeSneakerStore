/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */

package control;

import dao.DAO;
import entity.Account;
import entity.Cart;
import entity.Product;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.util.List;

/**
 *
 * @author MY PC
 */
@WebServlet(name="ManagerCartControl", urlPatterns={"/managerCart"})
public class ManagerCartControl extends HttpServlet {
   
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
        // Thong bao mot lan do servlet khac dat vao session (them vao gio, loi dat hang...)
        Object flashError = session.getAttribute("flashError");
        if (flashError != null) {
            request.setAttribute("error", flashError);
            session.removeAttribute("flashError");
        }
        Object flashMess = session.getAttribute("flashMess");
        if (flashMess != null) {
            request.setAttribute("mess", flashMess);
            session.removeAttribute("flashMess");
        }
        DAO dao = new DAO();
        List<Cart> list = dao.getCartByAccountID(accountID);
        List<Product> list2 = dao.getAllProduct();
      
        double totalMoney = 0;
        for(Cart o : list) {
            for(Product p : list2) {
                if(o.getProductID() == p.getId()) {
                    totalMoney += (p.getPrice() * o.getAmount());
                }
            }
        }
        
        double vatMoney = java.math.BigDecimal.valueOf(totalMoney).multiply(new java.math.BigDecimal("0.10"))
                .setScale(0, java.math.RoundingMode.HALF_UP).doubleValue();
        double totalMoneyVAT = totalMoney + vatMoney;
       
        request.setAttribute("listCart", list);
        request.setAttribute("listProduct", list2);
        request.setAttribute("vatMoney", vatMoney);
        request.setAttribute("totalMoney", totalMoney);
        request.setAttribute("totalMoneyVAT", totalMoneyVAT);
        request.getRequestDispatcher("Cart.jsp").forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Quan ly gio hang nguoi dung";
    }
}
