/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */

package control;

import dao.DAO;
import context.DBContext;
import entity.Category;
import entity.Product;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.List;
import java.util.Map;
import java.util.Collections;

/**
 *
 * @author MY PC
 */
@WebServlet(name="HomeControl", urlPatterns={"/home"})
public class HomeControl extends HttpServlet {
   
   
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
        
        //b1: get data from dao
        List<Category> listC = Collections.emptyList();
        Map<String, List<entity.ProductWithCategory>> categorizedProducts = Collections.emptyMap();
        List<Product> allProducts = Collections.emptyList();
        DBContext database = new DBContext();
        if (database.isConnected()) {
            database.closeConnection();
            DAO dao = new DAO();
            listC = dao.getAllCategory();
            categorizedProducts = dao.getProductsGroupedByCategory();
            allProducts = dao.getAllProduct();
        } else {
            request.setAttribute("databaseUnavailable", true);
        }
        int totalProduct = allProducts.size();
        List<Product> topProducts = allProducts.subList(0, Math.min(3, allProducts.size()));
        
        //b2: set data to jsp
        request.setAttribute("listCC", listC);
        request.setAttribute("categorizedProducts", categorizedProducts);
        request.setAttribute("totalProduct", totalProduct);
        request.setAttribute("topProducts", topProducts);
        request.setAttribute("listP", allProducts);

        request.getRequestDispatcher("Home.jsp").forward(request, response);
        //404 -> url
        //500 -> jsp properties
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
