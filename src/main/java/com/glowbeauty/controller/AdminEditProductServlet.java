package com.glowbeauty.controller;

import com.glowbeauty.dao.ProductDAO;
import com.glowbeauty.dao.CategoryDAO;
import com.glowbeauty.model.Product;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/admin/editProduct")
public class AdminEditProductServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (request.getSession().getAttribute("adminUser") == null) {
            response.sendRedirect(request.getContextPath() + "/admin-login.jsp");
            return;
        }
        int id = Integer.parseInt(request.getParameter("id"));
        request.setAttribute("product", new ProductDAO().getProductById(id));
        request.setAttribute("categories", new CategoryDAO().getAllCategories());
        request.getRequestDispatcher("product-edit.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        try {
            Product p = new Product();
            p.setId(Integer.parseInt(request.getParameter("id")));
            p.setName(request.getParameter("name"));
            p.setCategoryId(Integer.parseInt(request.getParameter("categoryId")));

            // İşte hayat kurtaran Virgül-Nokta dönüştürücüsü!
            String priceStr = request.getParameter("price");
            if (priceStr != null && !priceStr.isEmpty()) {
                priceStr = priceStr.replace(",", "."); // Virgülü noktaya çevirir
                p.setPrice(Double.parseDouble(priceStr));
            } else {
                p.setPrice(0.0);
            }

            p.setStock(Integer.parseInt(request.getParameter("stock")));
            p.setImageUrl(request.getParameter("imageUrl"));
            p.setDescription(request.getParameter("description"));

            new ProductDAO().updateProduct(p);
            response.sendRedirect(request.getContextPath() + "/admin/products");

        } catch (Exception e) {
            e.printStackTrace();
            // Eğer hala bir hata olursa adres çubuğunda "error=fail" yazacak ki bilelim
            response.sendRedirect(request.getContextPath() + "/admin/products?error=fail");
        }
    }
}