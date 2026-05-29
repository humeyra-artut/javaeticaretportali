package com.glowbeauty.controller;

import com.glowbeauty.dao.OrderDAO;
import com.glowbeauty.model.Order;
import com.glowbeauty.model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/my-orders")
public class MyOrdersServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        // Güvenlik: Giriş yapmamış biriyse login'e at
        if (user == null) {
            response.sendRedirect("login.jsp?error=unauthorized");
            return;
        }

        // Kullanıcının siparişlerini DAO'dan çek
        OrderDAO orderDAO = new OrderDAO();
        List<Order> myOrders = orderDAO.getOrdersByUserId(user.getId());

        // JSP'nin okuyabilmesi için request içine "orders" adıyla koy
        request.setAttribute("orders", myOrders);

        // my-orders.jsp sayfasına yönlendir
        request.getRequestDispatcher("my-orders.jsp").forward(request, response);
    }
}