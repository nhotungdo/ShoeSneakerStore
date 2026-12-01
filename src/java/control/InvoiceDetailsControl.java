package control;

import dao.DAO;
import dao.InvoiceDAO;
import entity.Account;
import entity.Invoice;
import entity.InvoiceDetail;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

@WebServlet(name = "InvoiceDetailsControl", urlPatterns = {"/invoiceDetail"})
public class InvoiceDetailsControl extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        request.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession();
        Account acc = (Account) session.getAttribute("acc");

        if (acc == null) {
            response.sendRedirect("login");
            return;
        }

        DAO dao = new DAO();
        String action = request.getParameter("action");

        // Xem chi tiet cac san pham trong hoa don
        if ("detail".equals(action)) {
            String maHDStr = request.getParameter("maHD");
            if (maHDStr != null && !maHDStr.trim().isEmpty()) {
                try {
                    int maHD = Integer.parseInt(maHDStr);
                    if (!new InvoiceDAO().canViewInvoice(maHD, acc.getId(), acc.getIsAdmin() == 1)) {
                        response.sendError(404, "Khong tim thay hoa don");
                        return;
                    }
                    List<InvoiceDetail> details = dao.getInvoiceDetailsByInvoiceID(maHD);
                    PrintWriter out = response.getWriter();
                    if (details.isEmpty()) {
                        out.println("<div class='alert alert-info text-center'>Đơn hàng này được tạo trước khi hệ thống lưu chi tiết sản phẩm.</div>");
                    } else {
                        out.println("<table class='table table-bordered table-striped'>");
                        out.println("<thead class='thead-dark'><tr><th>Hình ảnh</th><th>Sản phẩm</th><th>Size</th><th>Số lượng</th><th>Đơn giá</th><th>Thành tiền</th></tr></thead>");
                        out.println("<tbody>");
                        double grandTotal = 0;
                        for (InvoiceDetail d : details) {
                            double itemTotal = d.getPrice() * d.getAmount();
                            grandTotal += itemTotal;
                            String img = Html.escape(d.getProductImage());
                            out.println("<tr>");
                            out.println("<td style='width: 80px;'><img src='" + img + "' class='img-fluid' style='max-height: 60px;'></td>");
                            out.println("<td><strong>" + Html.escape(d.getProductName() != null ? d.getProductName() : ("SP #" + d.getProductID())) + "</strong></td>");
                            out.println("<td>" + Html.escape(d.getSize() != null ? d.getSize() : "-") + "</td>");
                            out.println("<td>" + d.getAmount() + "</td>");
                            out.println("<td>" + Html.money(d.getPrice()) + "</td>");
                            out.println("<td>" + Html.money(itemTotal) + "</td>");
                            out.println("</tr>");
                        }
                        out.println("</tbody>");
                        out.println("</table>");
                    }
                    return;
                } catch (NumberFormatException ex) {
                    response.sendError(400, "Ma hoa don khong hop le");
                    return;
                } catch (java.sql.SQLException ex) {
                    log("Khong the kiem tra hoa don", ex);
                    response.sendError(500, "Khong the tai hoa don");
                    return;
                }
            }
            response.sendError(400, "Thieu ma hoa don");
            return;
        }

        // Mac dinh: hien thi danh sach hoa don cua nguoi dung
        List<Invoice> invoices = dao.getInvoicesByUserAccount(acc.getId());
        request.setAttribute("invoices", invoices);
        request.setAttribute("user", acc.getUser());

        // Dat hang vua thanh cong -> hien the xac nhan dung mot lan (da xoa khoi session)
        Object placed = session.getAttribute("flashOrderSuccess");
        if (placed instanceof Integer) {
            int maHD = (Integer) placed;
            session.removeAttribute("flashOrderSuccess");
            request.setAttribute("placedMaHD", maHD);
            request.setAttribute("placedPaymentMethod", session.getAttribute("flashPaymentMethod"));
            session.removeAttribute("flashPaymentMethod");
            for (Invoice invoice : invoices) {
                if (invoice.getMaHD() == maHD) {
                    request.setAttribute("placedOrder", invoice);
                    break;
                }
            }
        }
        request.getRequestDispatcher("UserInvoice.jsp").forward(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Hien thi danh sach hoa don va chi tiet san pham cua hoa don";
    }
}
