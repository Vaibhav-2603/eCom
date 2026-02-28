package servlet;

import common.BaseClass;
import dao.ProductDAO;
import entity.Product;
import entity.User;
import enums.Role;

import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

public class ViewProductsServlet extends BaseClass {

    private ProductDAO productDAO = new ProductDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws IOException {

        User user = getLoggedUser(request);

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        List<Product> products;

        // ADMIN → see all
        if (user.getRole() == Role.ADMIN) {

            products = productDAO.findAll();

        }
        // VENDOR → see only his products
        else if (user.getRole() == Role.VENDOR) {

            products = productDAO.findByVendor(user);

        }
        // USER → see all
        else {

            products = productDAO.findAll();
        }

        request.setAttribute("products", products);

        try {
            request.getRequestDispatcher("/viewProducts.jsp")
                    .forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }
}