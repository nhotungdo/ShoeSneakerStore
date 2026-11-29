package control;

import dao.ProductDAO;
import entity.Product;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.List;

@WebServlet(name="SearchAjaxColorGrayControl", urlPatterns={"/searchAjaxColorGray"})
public class SearchAjaxColorGrayControl extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        request.setCharacterEncoding("UTF-8");

        ProductDAO dao = new ProductDAO();
        List<Product> list = dao.searchColorGray();

        // Dung chung fragment productGrid.jsp -> card giong het card server-render
        request.setAttribute("listP", list);
        request.getRequestDispatcher("/WEB-INF/jspf/productGrid.jsp").forward(request, response);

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
        return "Tim kiem san pham theo mau xam qua Ajax";
    }
}
