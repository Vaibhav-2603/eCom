package common;

import entity.User;
import enums.Role;
import jakarta.servlet.http.*;
import java.io.IOException;

public abstract class BaseClass extends HttpServlet {

    protected User getLoggedUser(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session == null)
            return null;
        return (User) session.getAttribute("loggedUser");
    }

    protected void requireRole(HttpServletRequest request,
                               HttpServletResponse response,
                               Role role) throws IOException {

        User user = getLoggedUser(request);

        if (user == null || user.getRole() != role) {
            response.sendRedirect("index.jsp");
        }
    }
}