package servlet;

import dao.UserDAO;
import enums.Role;
import entity.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import java.io.IOException;

public class RegisterServlet extends HttpServlet {

    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String name     = request.getParameter("name");
            String email    = request.getParameter("email");
            String password = request.getParameter("password");
            String roleParam = request.getParameter("role");

            if (name == null || email == null ||
                    password == null || roleParam == null) {
                response.sendRedirect("register.jsp?error=invalid");
                return;
            }

            // Prevent registering as ADMIN via form
            if ("ADMIN".equalsIgnoreCase(roleParam)) {
                response.sendRedirect("register.jsp?error=invalid");
                return;
            }

            Role role = Role.valueOf(roleParam.toUpperCase());

            if (userDAO.findByEmail(email) != null) {
                response.sendRedirect("register.jsp?error=exists");
                return;
            }

            User user = new User(name, email, password, role);

            // Vendors start as INACTIVE (pending admin approval)
            if (role == Role.VENDOR) {
                user.setActive(false);
            }

            userDAO.save(user);
            response.sendRedirect("login.jsp?success=true");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }
}
