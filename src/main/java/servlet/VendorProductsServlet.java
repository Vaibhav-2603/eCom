package servlet;

import common.BaseClass;
import dao.ProductDAO;
import entity.Product;
import entity.User;
import enums.Role;

import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

public class VendorProductsServlet extends BaseClass {

    private ProductDAO productDAO = new ProductDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws IOException {

        User user = getLoggedUser(request);

        if (user == null || user.getRole() != Role.VENDOR) {
            response.sendRedirect("accessDenied.jsp");
            return;
        }

        List<Product> products =
                productDAO.findByVendor(user);

        request.setAttribute("products", products);

        try {
            request.getRequestDispatcher("/vendorProducts.jsp")
                    .forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }
}