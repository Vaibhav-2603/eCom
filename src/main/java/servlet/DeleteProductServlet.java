package servlet;

import common.BaseClass;
import dao.ProductDAO;
import entity.Product;
import entity.User;
import enums.Role;

import jakarta.servlet.http.*;
import java.io.IOException;

public class DeleteProductServlet extends BaseClass {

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

        String idParam = request.getParameter("id");
        if (idParam == null) {
            response.sendRedirect("vendorProducts");
            return;
        }

        Long id = Long.parseLong(idParam);
        Product product = productDAO.findById(id);

        if (product == null) {
            response.sendRedirect("vendorProducts");
            return;
        }

        // Only VENDOR can delete their own products
        if (user.getRole() == Role.VENDOR
                && product.getVendor() != null
                && product.getVendor().getId().equals(user.getId())) {
            productDAO.delete(product);
            response.sendRedirect("vendorProducts");
            return;
        }

        // Admin cannot delete products
        response.sendRedirect("accessDenied.jsp");
    }
}
