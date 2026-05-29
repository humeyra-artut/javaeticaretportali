package com.glowbeauty.controller;

import com.glowbeauty.dao.CategoryDAO;
import com.glowbeauty.dao.ProductDAO;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/home")
public class HomeServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        CategoryDAO catDao = new CategoryDAO();
        ProductDAO prodDao = new ProductDAO();

        request.setAttribute("categories", catDao.getAllCategories());


        String catIdStr = request.getParameter("category");

        if (catIdStr != null && !catIdStr.isEmpty()) {
            try {
                int categoryId = Integer.parseInt(catIdStr);
                request.setAttribute("products", prodDao.getProductsByCategory(categoryId));

            } catch (NumberFormatException e) {

                request.setAttribute("products", prodDao.getAllActiveProducts());
            }
        } else {
            request.setAttribute("products", prodDao.getAllActiveProducts());
        }

        request.getRequestDispatcher("/home.jsp").forward(request, response);
    }
}