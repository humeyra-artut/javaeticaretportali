package com.glowbeauty.controller;

import com.glowbeauty.dao.ProductDAO;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/admin/deleteProduct")
public class AdminDeleteProductServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Güvenlik Kontrolü
        if (request.getSession().getAttribute("adminUser") == null) {
            response.sendRedirect(request.getContextPath() + "/admin-login.jsp");
            return;
        }

        // URL'den gelen ID'yi alıp DAO üzerinden siliyoruz
        String idParam = request.getParameter("id");
        if (idParam != null) {
            int id = Integer.parseInt(idParam);
            ProductDAO dao = new ProductDAO();
            dao.deleteProduct(id);
        }

        // Silme bitince listeye geri dön
        response.sendRedirect("products");
    }
}