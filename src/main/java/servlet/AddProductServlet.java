package servlet;

import common.BaseClass;
import dao.ProductDAO;
import entity.Product;
import entity.User;
import enums.Role;

import jakarta.servlet.http.*;
import java.io.IOException;

public class AddProductServlet extends BaseClass {

    private ProductDAO productDAO = new ProductDAO();

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws IOException {

        User user = getLoggedUser(request);

        // Only VENDOR can add products (not ADMIN)
        if (user == null || user.getRole() != Role.VENDOR) {
            response.sendRedirect("accessDenied.jsp");
            return;
        }

        try {
            String name        = request.getParameter("name");
            String description = request.getParameter("description");
            String category    = request.getParameter("category");
            String brand       = request.getParameter("brand");
            String imageUrl    = request.getParameter("imageUrl");
            String priceParam  = request.getParameter("price");
            String stockParam  = request.getParameter("stock");

            if (name == null || description == null ||
                    category == null || priceParam == null ||
                    stockParam == null ||
                    name.trim().isEmpty() ||
                    description.trim().isEmpty()) {
                response.sendRedirect("addProduct.jsp?error=invalid");
                return;
            }

            double price = Double.parseDouble(priceParam);
            int    stock = Integer.parseInt(stockParam);

            Product product = new Product();
            product.setName(name.trim());
            product.setDescription(description.trim());
            product.setPrice(price);
            product.setStock(stock);
            product.setCategory(category != null ? category.trim() : null);
            product.setBrand(brand != null ? brand.trim() : null);
            product.setImageUrl(imageUrl != null ? imageUrl.trim() : null);
            product.setVendor(user);

            productDAO.save(product);
            response.sendRedirect("vendorProducts");

        } catch (NumberFormatException e) {
            e.printStackTrace();
            response.sendRedirect("addProduct.jsp?error=number");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }
}
