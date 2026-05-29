package com.glowbeauty.controller;

import com.glowbeauty.dao.CategoryDAO;
import com.glowbeauty.dao.ProductDAO;
import com.glowbeauty.model.Product;
import com.glowbeauty.model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

// DÜZELTME 1: Tüm ürün işlemleri bu adreste toplandı
@WebServlet("/admin-products")
public class AdminProductServlet extends HttpServlet {

    // 1. Ürünleri Listeleme ve Formu Hazırlama (Eski AdminProductListServlet)
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        // DÜZELTME 2: Güncel Güvenlik Kontrolü
        User user = (User) request.getSession().getAttribute("user");
        if (user == null || !"ADMIN".equals(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/login.jsp?error=admin_only");
            return;
        }

        ProductDAO productDAO = new ProductDAO();
        CategoryDAO categoryDAO = new CategoryDAO();

        // Hem ürünleri listeye gönderiyoruz, hem de formdaki select kutusu için kategorileri gönderiyoruz
        request.setAttribute("products", productDAO.getAllProducts());
        request.setAttribute("categories", categoryDAO.getAllCategories());

        // Yeni arayüze yönlendirme
        request.getRequestDispatcher("/admin/products.jsp").forward(request, response);
    }

    // 2. Yeni Ürün Ekleme (Eski AdminProductServlet doPost kısmı)
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        // Güvenlik Kontrolü (POST isteği için de şart)
        User user = (User) request.getSession().getAttribute("user");
        if (user == null || !"ADMIN".equals(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/login.jsp?error=admin_only");
            return;
        }

        try {
            String name = request.getParameter("name");
            String categoryIdStr = request.getParameter("categoryId");
            String description = request.getParameter("description");
            String priceStr = request.getParameter("price");
            String stockStr = request.getParameter("stock");
            String imageUrl = request.getParameter("imageUrl");

            double price = 0.0;
            if (priceStr != null && !priceStr.isEmpty()) {
                priceStr = priceStr.replace(",", ".");
                price = Double.parseDouble(priceStr);
            }

            int stock = (stockStr != null && !stockStr.isEmpty()) ? Integer.parseInt(stockStr) : -1;
            int categoryId = (categoryIdStr != null && !categoryIdStr.isEmpty()) ? Integer.parseInt(categoryIdStr) : 0;

            if (name == null || name.trim().isEmpty() || price <= 0 || stock < 0 || categoryId <= 0) {
                // Şartlar sağlanmazsa hata parametresiyle geri at
                response.sendRedirect("admin-products?error=validation");
                return;
            }

            Product product = new Product();
            product.setName(name);
            product.setCategoryId(categoryId);
            product.setDescription(description);
            product.setPrice(price);
            product.setStock(stock);
            product.setImageUrl(imageUrl != null && !imageUrl.isEmpty() ? imageUrl : "default.png");
            product.setActive(true);

            ProductDAO dao = new ProductDAO();
            dao.addProduct(product);

            // İşlem bitince tekil adrese yönlendir (Sayfa yenilendiğinde tekrar form göndermesin diye)
            response.sendRedirect("admin-products");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin-products?error=system");
        }
    }
}