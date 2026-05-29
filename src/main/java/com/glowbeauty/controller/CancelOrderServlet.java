package com.glowbeauty.controller;

import com.glowbeauty.dao.OrderDAO;
import com.glowbeauty.model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/cancel-order")
public class CancelOrderServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");

        // Güvenlik: Giriş yapmamışsa engelle
        if (user == null) {
            response.sendRedirect("login.jsp?error=unauthorized");
            return;
        }

        String orderIdParam = request.getParameter("orderId");
        if (orderIdParam != null && !orderIdParam.isEmpty()) {
            int orderId = Integer.parseInt(orderIdParam);

            OrderDAO orderDAO = new OrderDAO();
            orderDAO.cancelOrder(orderId, user.getId());
        }

        // İşlem bitince siparişlerim sayfasına geri fırlat
        response.sendRedirect("my-orders");
    }
}