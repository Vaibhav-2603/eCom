package servlet;

import common.BaseClass;
import dao.*;
import entity.*;
import enums.Role;

import jakarta.servlet.http.*;
import java.io.IOException;

public class AddToCartServlet extends BaseClass {

    private CartDAO cartDAO = new CartDAO();
    private CartItemDAO cartItemDAO = new CartItemDAO();
    private ProductDAO productDAO = new ProductDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws IOException {

        User user = getLoggedUser(request);

        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        if (user.getRole() != Role.USER) {
            response.sendRedirect(request.getContextPath() + "/accessDenied.jsp");
            return;
        }

        Long productId;

        try {
            productId = Long.parseLong(request.getParameter("id"));
        } catch (Exception e) {
            response.sendRedirect(request.getContextPath() + "/products");
            return;
        }

        Product product = productDAO.findById(productId);

        if (product == null || product.getStock() <= 0) {
            response.sendRedirect(request.getContextPath() + "/products");
            return;
        }

        Cart cart = cartDAO.findByUserId(user.getId());

        if (cart == null) {
            cart = new Cart(user.getId());
            cartDAO.save(cart);
        }

        CartItem existing =
                cartItemDAO.findByCartIdAndProductId(
                        cart.getId(), productId);

        if (existing != null) {

            if (existing.getQuantity() < product.getStock()) {
                existing.setQuantity(existing.getQuantity() + 1);
                cartItemDAO.update(existing);
            }

        } else {

            cartItemDAO.save(
                    new CartItem(cart.getId(), productId, 1));
        }

        response.sendRedirect(request.getContextPath() + 
            ("true".equals(request.getParameter("buyNow")) ? "/viewCart" : "/cart"));
    }
}