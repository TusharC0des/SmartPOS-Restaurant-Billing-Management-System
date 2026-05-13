package com.dao;

import com.model.Menu;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class MenuDAO {
    
    public boolean addMenu(Menu menu) {
        String sql = "INSERT INTO menu (itemName, category, price, description, imagePath, createdAt) VALUES (?, ?, ?, ?, ?, NOW())";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, menu.getItemName());
            pstmt.setString(2, menu.getCategory());
            pstmt.setDouble(3, menu.getPrice());
            pstmt.setString(4, menu.getDescription());
            pstmt.setString(5, menu.getImagePath());
            
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<Menu> getAllMenus() {
        List<Menu> menus = new ArrayList<>();
        String sql = "SELECT id, itemName, category, price, description, imagePath, createdAt FROM menu ORDER BY itemName";
        
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                Menu menu = new Menu();
                menu.setId(rs.getInt("id"));
                menu.setItemName(rs.getString("itemName"));
                menu.setCategory(rs.getString("category"));
                menu.setPrice(rs.getDouble("price"));
                menu.setDescription(rs.getString("description"));
                menu.setImagePath(rs.getString("imagePath"));
                menu.setCreatedAt(rs.getString("createdAt"));
                menus.add(menu);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return menus;
    }

    public Menu getMenuById(int id) {
        String sql = "SELECT id, itemName, category, price, description, imagePath, createdAt FROM menu WHERE id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                Menu menu = new Menu();
                menu.setId(rs.getInt("id"));
                menu.setItemName(rs.getString("itemName"));
                menu.setCategory(rs.getString("category"));
                menu.setPrice(rs.getDouble("price"));
                menu.setDescription(rs.getString("description"));
                menu.setImagePath(rs.getString("imagePath"));
                menu.setCreatedAt(rs.getString("createdAt"));
                return menu;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return null;
    }

    public boolean deleteMenu(int id) {
        String sql = "DELETE FROM menu WHERE id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean updateMenu(Menu menu) {
        String sql = "UPDATE menu SET itemName = ?, category = ?, price = ?, description = ?, imagePath = ? WHERE id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, menu.getItemName());
            pstmt.setString(2, menu.getCategory());
            pstmt.setDouble(3, menu.getPrice());
            pstmt.setString(4, menu.getDescription());
            pstmt.setString(5, menu.getImagePath());
            pstmt.setInt(6, menu.getId());
            
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
