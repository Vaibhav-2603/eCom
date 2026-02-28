package servlet;

import common.BaseClass;
import dao.UserDAO;
import entity.User;
import enums.Role;

import jakarta.servlet.http.*;
import java.io.IOException;

public class ToggleUserStatusServlet extends BaseClass {

    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws IOException {

        User admin = getLoggedUser(request);

        if (admin == null || admin.getRole() != Role.ADMIN) {
            response.sendRedirect("accessDenied.jsp");
            return;
        }

        Long id = Long.parseLong(request.getParameter("id"));
        User user = userDAO.findById(id);

        if (user != null && user.getRole() != Role.ADMIN) {
            user.setActive(!user.isActive());
            userDAO.update(user);
        }

        response.sendRedirect("adminUsers");
    }
}