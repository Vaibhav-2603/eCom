package servlet;

import common.BaseClass;
import dao.CartItemDAO;

import jakarta.servlet.http.*;
import java.io.IOException;

public class RemoveFromCartServlet extends BaseClass {

    private CartItemDAO cartItemDAO = new CartItemDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws IOException {

        try {
            Long itemId =
                    Long.parseLong(request.getParameter("id"));
            cartItemDAO.delete(itemId);
        } catch (Exception ignored) {}

        response.sendRedirect(request.getContextPath() + "/cart");
    }
}