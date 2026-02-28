package servlet;

import common.BaseClass;
import dao.CartDAO;
import dao.CartItemDAO;
import dao.ProductDAO;
import entity.*;

import enums.Role;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.*;


public class ViewCartServlet extends BaseClass {

    private CartDAO cartDAO = new CartDAO();
    private CartItemDAO cartItemDAO = new CartItemDAO();
    private ProductDAO productDAO = new ProductDAO();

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
            request.setAttribute("items", new ArrayList<>());
        } else {

            List<CartItem> items = cartItemDAO.findByCartId(cart.getId());

            // Create list to hold product + quantity
            List<Map<String, Object>> cartDetails = new ArrayList<>();

            for (CartItem item : items) {
                Product product = productDAO.findById(item.getProductId());

                Map<String, Object> data = new HashMap<>();
                data.put("cartItemId", item.getId());
                data.put("product", product);
                data.put("quantity", item.getQuantity());

                cartDetails.add(data);
            }

            request.setAttribute("items", cartDetails);
        }

        try {
            request.getRequestDispatcher("viewCart.jsp")
                   .forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}