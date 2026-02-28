package servlet;

import dao.AdminDAO;
import entity.User;
import enums.Role;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

public class AdminVendorServlet extends HttpServlet {

    private AdminDAO adminDAO = new AdminDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("loggedUser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        User loggedUser = (User) session.getAttribute("loggedUser");

        if (loggedUser.getRole() != Role.ADMIN) {
            response.sendRedirect("accessDenied.jsp");
            return;
        }

        List<User> vendors = adminDAO.findAllVendors();
        request.setAttribute("vendors", vendors);
        request.getRequestDispatcher("adminVendors.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("loggedUser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        User loggedUser = (User) session.getAttribute("loggedUser");

        if (loggedUser.getRole() != Role.ADMIN) {
            response.sendRedirect("accessDenied.jsp");
            return;
        }

        Long id     = Long.parseLong(request.getParameter("userId"));
        String action = request.getParameter("action");

        if ("approve".equals(action)) {
            adminDAO.approveVendor(id);
        } else if ("block".equals(action)) {
            adminDAO.blockVendor(id);
        } else if ("delete".equals(action)) {
            adminDAO.deleteVendor(id);
        }

        response.sendRedirect("adminVendors");
    }
}
