package com.glowbeauty.controller;

import com.glowbeauty.model.User;
import com.glowbeauty.model.Order;
import com.glowbeauty.util.DBConnection;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

// DÜZELTME 1: Menümüzdeki adresle uyumlu olması için URL güncellendi
@WebServlet("/admin-orders")
public class AdminOrderServlet extends HttpServlet {

    // 1. AŞAMA: Tüm Siparişleri Çekip Ekrana Gösterme
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        // DÜZELTME 2: Güncel ve güvenli oturum kontrolü
        User user = (User) request.getSession().getAttribute("user");
        if (user == null || !"ADMIN".equals(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/login.jsp?error=admin_only");
            return;
        }

        // Veritabanından tüm siparişleri en yeniden en eskiye doğru çekiyoruz
        List<Order> allOrders = new ArrayList<>();
        String sql = "SELECT * FROM orders ORDER BY order_date DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                Order o = new Order();
                o.setId(rs.getInt("id"));
                o.setUserId(rs.getInt("user_id"));
                o.setOrderDate(rs.getTimestamp("order_date"));
                o.setTotalAmount(rs.getDouble("total_amount"));
                o.setStatus(rs.getString("status"));
                allOrders.add(o);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        // Çektiğimiz siparişleri JSP'ye "allOrders" adıyla paketliyoruz
        request.setAttribute("allOrders", allOrders);
        request.getRequestDispatcher("/admin/orders.jsp").forward(request, response);
    }

    // 2. AŞAMA: Sipariş Durumunu Güncelleme (Kılavuz Madde 6.5)
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        // Güvenlik duvarı (dışarıdan sahte form gönderilmesin diye)
        User user = (User) request.getSession().getAttribute("user");
        if (user == null || !"ADMIN".equals(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/login.jsp?error=admin_only");
            return;
        }

        try {
            int orderId = Integer.parseInt(request.getParameter("orderId"));
            String newStatus = request.getParameter("status");

            // Siparişin durumunu veritabanında güncelliyoruz
            String sql = "UPDATE orders SET status = ? WHERE id = ?";
            try (Connection conn = DBConnection.getConnection();
                 PreparedStatement stmt = conn.prepareStatement(sql)) {
                stmt.setString(1, newStatus);
                stmt.setInt(2, orderId);
                stmt.executeUpdate();
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        // İşlem bitince sayfayı yenilemek için aynı adrese geri yönlendir
        response.sendRedirect("admin-orders");
    }
}