/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */

package control;

import dao.DAO;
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

/**
 *
 * @author MY PC
 */
@WebServlet(name="ShopControl", urlPatterns={"/shop"})
public class ShopControl extends HttpServlet {
   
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
        DAO dao = new DAO();
//        List<Product> list = dao.getAllProduct();
        List<Category> listC = dao.getAllCategory();

       
        
        String cid = request.getParameter("cid");
        Category selectedCategory = null;
        if (cid != null && !cid.trim().isEmpty()) {
            for (Category c : listC) {
                if (String.valueOf(c.getCid()).equals(cid.trim())) {
                    selectedCategory = c;
                    break;
                }
            }
            if (selectedCategory == null) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Danh muc khong ton tai");
                return;
            }
        }

        int indexPage = 1;
        int endPage = 1;
        List<Product> list;
        if (selectedCategory != null) {
            // Dang xem theo danh muc: mot danh sach, khong phan trang
            list = dao.getProductByCID(String.valueOf(selectedCategory.getCid()));
        } else {
            String index = request.getParameter("index");
            try {
                indexPage = Math.max(1, Integer.parseInt(index));
            } catch (NumberFormatException ex) {
                indexPage = 1;
            }
            int allProduct = dao.countAllProduct();
            endPage = allProduct / 9;
            if (allProduct % 9 != 0) {
                endPage++;
            }
            endPage = Math.max(1, endPage);
            indexPage = Math.min(indexPage, endPage);
            list = dao.getProductByIndex(indexPage);
        }

        request.setAttribute("selectedCategory", selectedCategory);
        request.setAttribute("tag", indexPage);
        request.setAttribute("endPage", endPage);
        request.setAttribute("listCC", listC);
        request.setAttribute("listP", list);
        
        
        
        


        request.getRequestDispatcher("Shop.jsp").forward(request, response);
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
