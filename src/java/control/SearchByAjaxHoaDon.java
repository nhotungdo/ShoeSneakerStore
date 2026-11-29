/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */

package control;

import dao.DAO;
import entity.Account;
import entity.Invoice;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.List;

/**
 *
 * @author MY PC
 */
@WebServlet(name="SearchByAjaxHoaDon", urlPatterns={"/searchAjaxHoaDon"})
public class SearchByAjaxHoaDon extends HttpServlet {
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
        if (RoleCheck.requireAdmin(request, response) == null) {
            return;
        }
        String date = request.getParameter("ngayXuat");
        if (date == null || date.isEmpty()) {
            date = request.getParameter("date");
        }
        DAO dao = new DAO();
        List<Invoice> listInvoiceByDate;
        if (date == null || date.trim().isEmpty()) {
            listInvoiceByDate = dao.getAllInvoice();
        } else {
            try {
                date = java.time.LocalDate.parse(date).toString();
            } catch (java.time.format.DateTimeParseException ex) {
                response.sendError(400, "Ngay khong hop le");
                return;
            }
            listInvoiceByDate = dao.searchByNgayXuat(date);
        }
        List<Account> listAllAccount = dao.getAllAccount();
        PrintWriter out = response.getWriter(); 
        double total;
        for (Invoice o : listInvoiceByDate) {
        	for (Account a : listAllAccount) {
        		if(o.getAccountID() == a.getId()) {	
        			total = Math.round((o.getTotal()) * 100.0) / 100.0;
        	out.println("<tr>\r\n"
        			+ "                  <th scope=\"row\"></th>\r\n"
        			+ "                  <td>"+o.getMaHD()+"</td>\r\n"
                    + "                  <td>"+Html.escape(a.getUser())+"</td>\r\n"
                    + "                  <td>"+Html.money(total)+"</td>\r\n"
        			+ "                  <td>"+o.getDate()+"</td> \r\n"
        			+ "                  <td><button type=\"button\" class=\"btn btn-outline-primary btn-sm\" onclick=\"viewDetail("+o.getMaHD()+")\"><i class=\"fas fa-eye mr-1\"></i> Xem chi tiết</button></td> \r\n"
        			+ "                </tr>");
        		}
        		}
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
