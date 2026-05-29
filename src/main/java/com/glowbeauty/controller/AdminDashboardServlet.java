package com.glowbeauty.controller;

import com.glowbeauty.dao.AdminDAO;
import com.glowbeauty.model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.Map;

@WebServlet("/admin/dashboard")
public class AdminDashboardServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        //  LoginServlet ile uyumlu olması için "user" objesini çekiyoruz
        User user = (User) request.getSession().getAttribute("user");

        // Güvenlik Kontrolü: Giriş yapmamışsa veya rolü ADMIN değilse login sayfasına at
        if (user == null || !"ADMIN".equals(user.getRole())) {
            // context path ile ana dizindeki login'e yolluyoruz
            response.sendRedirect(request.getContextPath() + "/login.jsp?error=admin_only");
            return;
        }

        // 2. DÜZELTME: Bütün sayıları tek tek manuel çekmek yerine yazdığımız AdminDAO'yu kullanıyoruz
        AdminDAO adminDAO = new AdminDAO();
        Map<String, Integer> stats = adminDAO.getDashboardStats();

        // İstatistikleri JSP'ye gönderiyoruz
        request.setAttribute("stats", stats);

        request.getRequestDispatcher("/admin/dashboard.jsp").forward(request, response);
    }
}