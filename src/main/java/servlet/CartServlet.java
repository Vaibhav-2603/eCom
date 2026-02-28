package servlet;

import common.BaseClass;
import dao.*;
import entity.*;
import enums.Role;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.*;

public class CartServlet extends BaseClass {

    private CartDAO     cartDAO     = new CartDAO();
    private CartItemDAO cartItemDAO = new CartItemDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        User user = getLoggedUser(request);

        // Must be a logged-in USER
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        if (user.getRole() != Role.USER) {
            response.sendRedirect(request.getContextPath() + "/accessDenied.jsp");
            return;
        }

        Cart cart = cartDAO.findByUserId(user.getId());

        // Always set a non-null list so cart.jsp never NPEs
        List<CartItem> items = new ArrayList<>();
        if (cart != null) {
            items = cartItemDAO.findByCartId(cart.getId());
        }

        request.setAttribute("items", items);
        request.getRequestDispatcher("/cart.jsp").forward(request, response);
    }
}
