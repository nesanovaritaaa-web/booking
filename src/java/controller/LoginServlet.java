package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        // === VALIDASI USER ===
        boolean valid =
                ("nesanovarita".equals(username) && "291107".equals(password)) ||
                ("adminnesa".equals(username) && "HwangNesa29".equals(password));

        if (valid) {
            HttpSession session = request.getSession(true);

            // simpan user
            session.setAttribute("user", username);

            // === SET ROLE DI SINI (WAJIB) ===
            if ("adminnesa".equals(username)) {
                session.setAttribute("role", "admin");
            } else {
                session.setAttribute("role", "user");
            }

            response.sendRedirect("dashboard.jsp");

        } else {
            request.setAttribute("error", "Username atau password salah.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}
