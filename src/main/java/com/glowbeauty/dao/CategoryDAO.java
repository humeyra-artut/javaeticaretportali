package com.glowbeauty.dao;

import com.glowbeauty.model.Category;
import com.glowbeauty.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CategoryDAO {
    public List<Category> getAllCategories() {
        List<Category> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement("SELECT * FROM categories");
             ResultSet rs = stmt.executeQuery()) {
            while (rs.next()) {
                list.add(new Category(rs.getInt("id"), rs.getString("name")));
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public void addCategory(String name) {
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement("INSERT INTO categories (name) VALUES (?)")) {
            stmt.setString(1, name);
            stmt.executeUpdate();
        } catch (SQLException e) { e.printStackTrace(); }
    }

    public void updateCategory(int id, String name) {
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement("UPDATE categories SET name = ? WHERE id = ?")) {
            stmt.setString(1, name);
            stmt.setInt(2, id);
            stmt.executeUpdate();
        } catch (SQLException e) { e.printStackTrace(); }
    }

    public void deleteCategory(int id) {
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement("DELETE FROM categories WHERE id = ?")) {
            stmt.setInt(1, id);
            stmt.executeUpdate();
        } catch (SQLException e) { e.printStackTrace(); }
    }

    // ID'ye göre tek bir kategori getiren metot
    public com.glowbeauty.model.Category getCategoryById(int id) {
        com.glowbeauty.model.Category c = null;
        String sql = "SELECT * FROM categories WHERE id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, id);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                c = new com.glowbeauty.model.Category();
                c.setId(rs.getInt("id"));             // Kılavuzdaki id alanı [cite: 209]
                c.setName(rs.getString("name"));       // Kılavuzdaki name alanı [cite: 210]
                c.setDescription(rs.getString("description")); // Kılavuzdaki description alanı [cite: 211]
                c.setActive(rs.getBoolean("is_active")); // Kılavuzdaki is_active alanı [cite: 212]
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return c;
    }
}