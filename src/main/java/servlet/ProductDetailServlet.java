package servlet;

import common.BaseClass;
import dao.ProductDAO;
import entity.Product;
import entity.User;

import jakarta.servlet.http.*;
import java.io.IOException;

public class ProductDetailServlet extends BaseClass {

    private ProductDAO productDAO = new ProductDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws IOException {

        String idParam = request.getParameter("id");
        if (idParam == null) {
            response.sendRedirect("index.jsp");
            return;
        }

        try {
            Long id = Long.parseLong(idParam);
            Product product = productDAO.findById(id);

            if (product == null) {
                response.sendRedirect("index.jsp");
                return;
            }

            User user = getLoggedUser(request);
            request.setAttribute("product", product);
            request.setAttribute("loggedUser", user);

            request.getRequestDispatcher("/productDetail.jsp")
                   .forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }
}
