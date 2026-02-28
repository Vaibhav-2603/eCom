package servlet;

import dao.ProductDAO;
import entity.Product;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

public class CategoryProductsServlet extends HttpServlet {

    private ProductDAO productDAO = new ProductDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        try {

            String category = request.getParameter("category");

            // ================= VALIDATION =================

            if (category == null || category.trim().isEmpty()) {
                response.sendRedirect("index.jsp");
                return;
            }

            category = category.trim();

            // ================= FETCH PRODUCTS =================

            List<Product> products =
                    productDAO.findByCategory(category);

            request.setAttribute("products", products);
            request.setAttribute("categoryName", category);

            // ================= FORWARD =================

            request.getRequestDispatcher("/categoryProducts.jsp")
                    .forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }
}