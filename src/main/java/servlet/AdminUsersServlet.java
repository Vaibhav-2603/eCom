package servlet;

import common.BaseClass;
import dao.UserDAO;
import entity.User;
import enums.Role;

import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

public class AdminUsersServlet extends BaseClass {

    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws IOException {

        User admin = getLoggedUser(request);

        // Only ADMIN allowed
        if (admin == null || admin.getRole() != Role.ADMIN) {
            response.sendRedirect("accessDenied.jsp");
            return;
        }

        List<User> users = userDAO.findAll();
        request.setAttribute("users", users);

        try {
            request.getRequestDispatcher("adminUsers.jsp")
                   .forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }
}