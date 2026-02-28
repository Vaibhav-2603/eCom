package servlet;

import common.BaseClass;
import dao.ProductDAO;
import entity.Product;
import entity.User;
import enums.Role;

import jakarta.servlet.http.*;
import java.io.IOException;

public class UpdateProductServlet extends BaseClass {

    private ProductDAO productDAO = new ProductDAO();

    // Load update form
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
            response.sendRedirect("products");
            return;
        }

        Long id = Long.parseLong(idParam);
        Product product = productDAO.findById(id);

        if (product == null) {
            response.sendRedirect("products");
            return;
        }

        // ADMIN can update any product (limited fields)
        // VENDOR can update only their own product
        boolean isOwner = user.getRole() == Role.VENDOR
                && product.getVendor() != null
                && product.getVendor().getId().equals(user.getId());

        if (user.getRole() == Role.ADMIN || isOwner) {

            request.setAttribute("product", product);
            // Pass flag so JSP can hide stock field for admin
            request.setAttribute("isAdmin", user.getRole() == Role.ADMIN);

            try {
                request.getRequestDispatcher("/update.jsp")
                        .forward(request, response);
            } catch (Exception e) {
                e.printStackTrace();
                response.sendRedirect("error.jsp");
            }
            return;
        }

        response.sendRedirect("accessDenied.jsp");
    }

    // Save updated product
    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws IOException {

        User user = getLoggedUser(request);

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        Long id = Long.parseLong(request.getParameter("id"));
        Product product = productDAO.findById(id);

        if (product == null) {
            response.sendRedirect("products");
            return;
        }

        if (user.getRole() == Role.ADMIN) {
            // Admin: only update name, description, price
            String name = request.getParameter("name");
            String description = request.getParameter("description");
            String priceParam = request.getParameter("price");

            if (name != null && !name.trim().isEmpty())
                product.setName(name.trim());
            if (description != null)
                product.setDescription(description.trim());
            if (priceParam != null && !priceParam.isEmpty())
                product.setPrice(Double.parseDouble(priceParam));

            productDAO.update(product);

            if (request.getParameter("from") != null && request.getParameter("from").equals("viewProducts")) {
                response.sendRedirect("viewProducts");
            } else {
                response.sendRedirect("viewProducts");
            }
            return;
        }

        if (user.getRole() == Role.VENDOR
                && product.getVendor() != null
                && product.getVendor().getId().equals(user.getId())) {

            product.setName(request.getParameter("name"));
            product.setDescription(request.getParameter("description"));
            product.setPrice(Double.parseDouble(request.getParameter("price")));
            String stockParam = request.getParameter("stock");
            if (stockParam != null && !stockParam.isEmpty()) {
                product.setStock(Integer.parseInt(stockParam));
            }

            productDAO.update(product);
            response.sendRedirect("vendorProducts");
            return;
        }

        response.sendRedirect("accessDenied.jsp");
    }
}
