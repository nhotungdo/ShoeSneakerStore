package control;

import dao.DAO;
import entity.Account;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet(name="EditProfileControl", urlPatterns={"/editProfile"})
public class EditProfileControl extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        Account a = session == null ? null : (Account) session.getAttribute("acc");
        if (a == null) {
            response.sendRedirect("login");
            return;
        }
        request.getRequestDispatcher("EditProfile.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        request.setCharacterEncoding("UTF-8");
        HttpSession session = request.getSession(false);
        Account a = session == null ? null : (Account) session.getAttribute("acc");
        if (a == null) {
            response.sendRedirect("login");
            return;
        }
        int id = a.getId();
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String email = request.getParameter("email");
        DAO dao = new DAO();

        dao.editProfile(username, password, email, id);

        // Cap nhat lai doi tuong trong session
        a.setUser(username);
        a.setPass(password);
        a.setEmail(email);
        session.setAttribute("acc", a);

        request.setAttribute("mess", "Cập nhật tài khoản thành công!");
        request.getRequestDispatcher("EditProfile.jsp").forward(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Cap nhat ho so ca nhan";
    }
}
