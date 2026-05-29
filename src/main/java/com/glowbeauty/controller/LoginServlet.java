package com.glowbeauty.controller;

import com.glowbeauty.dao.UserDAO;
import com.glowbeauty.model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private UserDAO userDAO;

    public void init() {
        userDAO = new UserDAO();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String email = request.getParameter("email");
        String password = request.getParameter("password");
        User loggedInUser = userDAO.loginUser(email, password);
        if (loggedInUser != null) {
            request.getSession().setAttribute("user", loggedInUser);
            if ("ADMIN".equals(loggedInUser.getRole())) {
                response.sendRedirect("admin/dashboard");
            }
            else {
                response.sendRedirect("home");
            }
        } else {
            response.sendRedirect("login.jsp?error=invalid");
        }
    }
}