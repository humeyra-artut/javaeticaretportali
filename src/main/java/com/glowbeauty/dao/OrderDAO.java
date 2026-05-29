package com.glowbeauty.dao;

import com.glowbeauty.model.CartItem;
import com.glowbeauty.util.DBConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.List;

public class OrderDAO {

    public boolean placeOrder(int userId, double totalAmount, List<CartItem> cartItems) {
        String insertOrderSql = "INSERT INTO orders (user_id, order_date, total_amount, status) VALUES (?, NOW(), ?, 'Beklemede')";        String insertItemSql = "INSERT INTO order_items (order_id, product_id, quantity, unit_price, subtotal) VALUES (?, ?, ?, ?, ?)";
        // EKSİK OLAN KISIM EKLENDİ: Stok miktarını azaltacak SQL sorgusu
        String updateStockSql = "UPDATE products SET stock = stock - ? WHERE id = ?";

        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            // Tüm işlemleri bir bütün olarak yapmak için otomatik kaydetmeyi kapatıyoruz
            conn.setAutoCommit(false);

            try (PreparedStatement orderStmt = conn.prepareStatement(insertOrderSql, Statement.RETURN_GENERATED_KEYS)) {
                orderStmt.setInt(1, userId);
                orderStmt.setDouble(2, totalAmount);
                orderStmt.executeUpdate();
                System.out.println("ORDER INSERT ÇALIŞTI");

                try (ResultSet rs = orderStmt.getGeneratedKeys()) {
                    if (rs.next()) {
                        int orderId = rs.getInt(1);

                        // Sipariş detaylarını ve stok güncellemelerini hazırlıyoruz
                        try (PreparedStatement itemStmt = conn.prepareStatement(insertItemSql);
                             PreparedStatement stockStmt = conn.prepareStatement(updateStockSql)) {

                            for (CartItem item : cartItems) {
                                // 1. Sipariş detaylarını batch'e ekle
                                itemStmt.setInt(1, orderId);
                                itemStmt.setInt(2, item.getProduct().getId());
                                itemStmt.setInt(3, item.getQuantity());
                                itemStmt.setDouble(4, item.getProduct().getPrice());
                                itemStmt.setDouble(5, item.getProduct().getPrice() * item.getQuantity());
                                itemStmt.addBatch();

                                // 2. Stok düşme işlemini batch'e ekle
                                stockStmt.setInt(1, item.getQuantity());
                                stockStmt.setInt(2, item.getProduct().getId());
                                stockStmt.addBatch();
                            }

                            // Hazırlanan sorguları tek seferde veritabanına gönder
                            itemStmt.executeBatch();
                            stockStmt.executeBatch();
                        }
                    } else {
                        conn.rollback();
                        return false;
                    }
                }
            }

            System.out.println("COMMIT ÇALIŞTI");
            // Her şey başarılıysa işlemleri onayla (veritabanına kalıcı yaz)
            conn.commit();
            return true;

        } catch (SQLException e) {
            if (conn != null) {
                try {
                    // Hata olursa hiçbir işlemi kaydetme, geri al
                    conn.rollback();
                } catch (SQLException ex) {
                    ex.printStackTrace();
                }
            }
            e.printStackTrace();
        } finally {
            if (conn != null) {
                try {
                    conn.setAutoCommit(true);
                    conn.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                    System.out.println("SQL HATASI: " + e.getMessage());
                }
            }
        }
        return false;
    }

    // Kullanıcının sipariş geçmişini getiren metot
    public List<com.glowbeauty.model.Order> getOrdersByUserId(int userId) {
        List<com.glowbeauty.model.Order> orderList = new java.util.ArrayList<>();
        String sql = "SELECT * FROM orders WHERE user_id = ? ORDER BY order_date DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, userId);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    com.glowbeauty.model.Order order = new com.glowbeauty.model.Order();
                    order.setId(rs.getInt("id"));
                    order.setUserId(rs.getInt("user_id"));
                    order.setOrderDate(rs.getTimestamp("order_date"));
                    order.setTotalAmount(rs.getDouble("total_amount"));
                    order.setStatus(rs.getString("status"));
                    orderList.add(order);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return orderList;
    }

    // Kullanıcının kendi siparişini iptal etmesi (Sadece 'Beklemede' ise)
    public boolean cancelOrder(int orderId, int userId) {
        String sql = "UPDATE orders SET status = 'İptal Edildi' WHERE id = ? AND user_id = ? AND status = 'Beklemede'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, orderId);
            stmt.setInt(2, userId);

            int updatedRows = stmt.executeUpdate();
            return updatedRows > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
}