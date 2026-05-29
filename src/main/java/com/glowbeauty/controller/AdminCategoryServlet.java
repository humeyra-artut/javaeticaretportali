package com.glowbeauty.controller;

import com.glowbeauty.dao.CategoryDAO;
import com.glowbeauty.model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

// Sidebar'daki linkimizle eşleştirdik
@WebServlet("/admin-categories")
public class AdminCategoryServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        // TESPİT 1 DÜZELTMESİ: Doğru güvenlik duvarı
        User user = (User) request.getSession().getAttribute("user");
        if (user == null || !"ADMIN".equals(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/login.jsp?error=admin_only");
            return;
        }

        CategoryDAO dao = new CategoryDAO();
        String action = request.getParameter("action");

        if ("delete".equals(action)) {
            // İleride pasif yapma metodu yazarsan burayı dao.deactivateCategory(id) yapabilirsin
            dao.deleteCategory(Integer.parseInt(request.getParameter("id")));
            response.sendRedirect("admin-categories");
            return;
        }

        // JSP formumuzda kullanabilmek için listeyi "categories" adıyla gönderiyoruz (Senin jsp kodunda ne isim verdiysen onunla eşleşmeli, genelde categories kullanıyoruz)
        request.setAttribute("categories", dao.getAllCategories());

        // TESPİT 2 DÜZELTMESİ: Doğru JSP dosya yolu
        request.getRequestDispatcher("/admin/categories.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        // POST işlemi için de güvenlik duvarını koyuyoruz ki dışarıdan form post edilemesin
        User user = (User) request.getSession().getAttribute("user");
        if (user == null || !"ADMIN".equals(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/login.jsp?error=admin_only");
            return;
        }

        String action = request.getParameter("action");
        CategoryDAO dao = new CategoryDAO();

        if ("update".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            String newName = request.getParameter("name");
            dao.updateCategory(id, newName);
        } else {
            // Normal ekleme işlemi
            String name = request.getParameter("name");
            if (name != null && !name.trim().isEmpty()) {
                dao.addCategory(name);
            }
        }

        // İşlem bitince Servlet'in kendisine geri yönlendiriyoruz (404 yememek için)
        response.sendRedirect("admin-categories");
    }
}