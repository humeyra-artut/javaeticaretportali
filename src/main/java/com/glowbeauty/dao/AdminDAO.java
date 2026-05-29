package com.glowbeauty.dao;

import com.glowbeauty.util.DBConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.HashMap;
import java.util.Map;

public class AdminDAO {

    public Map<String, Integer> getDashboardStats() {
        Map<String, Integer> stats = new HashMap<>();

        String queryUsers = "SELECT COUNT(*) FROM users WHERE role = 'CUSTOMER'";
        String queryProducts = "SELECT COUNT(*) FROM products";
        String queryCategories = "SELECT COUNT(*) FROM categories";
        String queryOrders = "SELECT COUNT(*) FROM orders";
        String queryPendingOrders = "SELECT COUNT(*) FROM orders WHERE status = 'Beklemede' OR status = 'PENDING'";

        try (Connection conn = DBConnection.getConnection()) {
            stats.put("totalUsers", getCount(conn, queryUsers));
            stats.put("totalProducts", getCount(conn, queryProducts));
            stats.put("totalCategories", getCount(conn, queryCategories));
            stats.put("totalOrders", getCount(conn, queryOrders));
            stats.put("pendingOrders", getCount(conn, queryPendingOrders));
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return stats;
    }

    // Tekrarlanan kodlardan kurtulmak için yardımcı metot
    private int getCount(Connection conn, String sql) throws SQLException {
        try (PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        }
        return 0;
    }
}