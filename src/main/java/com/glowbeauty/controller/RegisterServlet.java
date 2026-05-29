package com.glowbeauty.controller;

import com.glowbeauty.dao.UserDAO;
import com.glowbeauty.model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private UserDAO userDAO;

    public void init() {
        userDAO = new UserDAO();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");
        //  E-posta zaten kayıtlı mı?
        if (userDAO.isEmailExists(email)) {
            response.sendRedirect("register.jsp?error=email_exists");
            return;
        }
        User newUser = new User();
        newUser.setFullName(fullName);
        newUser.setEmail(email);
        newUser.setPassword(password);
        newUser.setPhone(phone);
        newUser.setAddress(address);
        newUser.setRole("CUSTOMER");
        boolean isRegistered = userDAO.registerUser(newUser);
        if (isRegistered) {
            response.sendRedirect("login.jsp?success=true");
        } else {
            response.sendRedirect("register.jsp?error=true");
        }
    }
}