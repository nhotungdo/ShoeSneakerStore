/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */

package control;

import dao.ReviewDAO;
import entity.Account;
import entity.Review;
import java.io.IOException;
import java.io.PrintWriter;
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
@WebServlet(name="AddReviewControl", urlPatterns={"/addReview"})
public class AddReviewControl extends HttpServlet {
   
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
        if(a==null) {
            response.sendError(401, "Vui long dang nhap de danh gia");
        	return;
        }
        int accountID = a.getId();
        String contentReview = request.getParameter("contentReview");
        ReviewDAO dao = new ReviewDAO();
        Review newReview;
        try {
            int productID = Integer.parseInt(request.getParameter("productID"));
            if (contentReview == null || contentReview.trim().isEmpty() || contentReview.length() > 5000) {
                response.sendError(400, "Danh gia phai co tu 1 den 5000 ky tu");
                return;
            }
            if (!dao.hasPurchased(accountID, productID)) {
                response.sendError(403, "Ban chi co the danh gia san pham da mua");
                return;
            }
            newReview = dao.createReview(accountID, productID, contentReview.trim());
        } catch (NumberFormatException ex) {
            response.sendError(400, "San pham khong hop le");
            return;
        } catch (java.sql.SQLException ex) {
            log("Khong the luu danh gia", ex);
            response.sendError(500, "Khong the luu danh gia");
            return;
        }
        PrintWriter out = response.getWriter();

        
            out.println("<div class=\"ss-review\">"
            		+ "<div class=\"ss-review__avatar\" aria-hidden=\"true\">?</div>"
            		+ "<div>"
            		+ "<div class=\"ss-review__head\">"
                    + "<strong>" + Html.escape(a.getUser()) + "</strong>"
                    + "<span class=\"ss-soft\">" + Html.escape(String.valueOf(newReview.getDateReview())) + "</span>"
            		+ "</div>"
                    + "<p class=\"ss-review__body\">" + Html.escape(newReview.getContentReview()) + "</p>"
            		+ "</div>"
            		+ "</div>");
       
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
