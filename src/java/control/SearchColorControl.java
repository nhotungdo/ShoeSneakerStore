package control;

import dao.ProductDAO;
import entity.Product;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.*;

@WebServlet(name = "SearchColorControl", urlPatterns = {"/searchColor"})
public class SearchColorControl extends HttpServlet {
    private static final Map<String, List<String>> COLORS = Map.of(
            "white", List.of("white", "trắng"), "gray", List.of("gray", "grey", "xám"),
            "black", List.of("black", "đen"), "green", List.of("green", "xanh lá"),
            "blue", List.of("blue", "navy", "xanh dương", "xanh navy"),
            "yellow", List.of("yellow", "vàng"), "red", List.of("red", "đỏ"),
            "teal", List.of("teal", "xanh ngọc"));

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String color = request.getParameter("color");
        List<String> names = color == null ? null : COLORS.get(color.toLowerCase(Locale.ROOT));
        if (names == null) {
            response.sendError(400, "Mau sac khong hop le");
            return;
        }

        List<Product> products = new ProductDAO().getAllProduct();
        List<Product> list = new ArrayList<>();
        for (Product product : products) {
            String value = product.getColor() == null ? "" : product.getColor().toLowerCase(Locale.ROOT);
            if (names.stream().anyMatch(value::contains)) {
                list.add(product);
            }
        }

        // Dung chung fragment productGrid.jsp -> card giong het card server-render
        request.setAttribute("listP", list);
        request.getRequestDispatcher("/WEB-INF/jspf/productGrid.jsp").forward(request, response);
    }
}
