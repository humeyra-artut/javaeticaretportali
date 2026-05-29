package com.glowbeauty.controller;

import com.glowbeauty.dao.ProductDAO;
import com.glowbeauty.dao.CategoryDAO;
import com.glowbeauty.model.Product;
import com.glowbeauty.model.Category;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/product-detail")
public class ProductDetailServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            String idParam = request.getParameter("id");
            if (idParam == null || idParam.isEmpty()) {
                response.sendRedirect("home");
                return;
            }
            int productId = Integer.parseInt(idParam);
            ProductDAO productDAO = new ProductDAO();
            Product product = productDAO.getProductById(productId);
            if (product == null) {
                response.sendRedirect("home");
                return;
            }
            CategoryDAO categoryDAO = new CategoryDAO();
            Category category = categoryDAO.getCategoryById(product.getCategoryId());
            request.setAttribute("product", product);
            request.setAttribute("category", category);
            request.getRequestDispatcher("product-detail.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("home");
        }
    }
}