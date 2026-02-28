package servlet;

import dao.UserDAO;
import entity.User;
import enums.Role;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import java.io.IOException;

public class LoginServlet extends HttpServlet {

    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String email    = request.getParameter("email");
            String password = request.getParameter("password");

            if (email == null || password == null ||
                    email.trim().isEmpty() || password.trim().isEmpty()) {
                response.sendRedirect("login.jsp?error=invalid");
                return;
            }

            email    = email.trim();
            password = password.trim();

            User user = userDAO.findByEmail(email);

            if (user != null && user.getPassword().equals(password)) {

                // Vendor pending approval check
                if (user.getRole() == Role.VENDOR && !user.isActive()) {
                    response.sendRedirect("login.jsp?error=pending");
                    return;
                }

                // Regular inactive (blocked) user/vendor
                if (!user.isActive()) {
                    response.sendRedirect("login.jsp?error=true");
                    return;
                }

                HttpSession session = request.getSession();
                session.setAttribute("loggedUser", user);

                if (user.getRole() == Role.ADMIN) {
                    response.sendRedirect("adminDashboard.jsp");
                } else if (user.getRole() == Role.VENDOR) {
                    response.sendRedirect("vendorDashboard.jsp");
                } else {
                    response.sendRedirect("index.jsp");
                }

            } else {
                response.sendRedirect("login.jsp?error=true");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }
}
