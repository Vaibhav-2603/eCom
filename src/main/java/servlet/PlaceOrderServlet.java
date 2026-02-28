package servlet;

import common.BaseClass;
import dao.*;
import entity.*;
import enums.Role;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.time.LocalDateTime;
import java.util.List;


public class PlaceOrderServlet extends BaseClass {

    private CartDAO cartDAO = new CartDAO();
    private CartItemDAO cartItemDAO = new CartItemDAO();
    private ProductDAO productDAO = new ProductDAO();
    private OrderDAO orderDAO = new OrderDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws IOException {

        User user = getLoggedUser(request);

        if (user == null || user.getRole() != Role.USER) {
            response.sendRedirect("login.jsp");
            return;
        }

        Cart cart = cartDAO.findByUserId(user.getId());

        if (cart == null) {
            response.sendRedirect("cart");
            return;
        }

        List<CartItem> items = cartItemDAO.findByCartId(cart.getId());

        if (items == null || items.isEmpty()) {
            response.sendRedirect("cart");
            return;
        }

        double total = 0;

        for (CartItem item : items) {

            Product product = productDAO.findById(item.getProductId());

            if (product == null || product.getStock() < item.getQuantity()) {
                response.sendRedirect("cart");
                return;
            }

            total += product.getPrice() * item.getQuantity();

            // Deduct stock
            product.setStock(product.getStock() - item.getQuantity());
            productDAO.update(product);
        }

        // Create Order
        Order order = new Order(
                user.getId(),
                total,
                LocalDateTime.now()
        );

        orderDAO.save(order);

        // Clear Cart
        cartItemDAO.deleteByCartId(cart.getId());

        response.sendRedirect("orderSuccess.jsp");
    }
}