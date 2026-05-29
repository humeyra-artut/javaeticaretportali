package com.glowbeauty.controller;

import com.glowbeauty.dao.UserDAO;
import com.glowbeauty.model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/admin-users")
public class AdminUserServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        // Kılavuz Madde 6.1: Admin olmayanların erişimini engelle
        User sessionUser = (User) request.getSession().getAttribute("user");
        if (sessionUser == null || !"ADMIN".equals(sessionUser.getRole())) {
            response.sendRedirect(request.getContextPath() + "/login.jsp?error=admin_only");
            return;
        }

        // DAO üzerinden tüm kullanıcıları çek
        UserDAO userDAO = new UserDAO();
        List<User> userList = userDAO.getAllUsers();

        // JSP sayfasına "userList" adıyla gönder
        request.setAttribute("userList", userList);
        request.getRequestDispatcher("/admin/users.jsp").forward(request, response);
    }
}