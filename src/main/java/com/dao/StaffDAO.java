package com.dao;

import com.model.Staff;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class StaffDAO {
    
    public boolean addStaff(Staff staff) {
        String sql = "INSERT INTO staff (name, position, phone, email, shift, joinDate, performanceRating, status) VALUES (?, ?, ?, ?, ?, ?, 4.5, 'offline')";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, staff.getName());
            pstmt.setString(2, staff.getPosition());
            pstmt.setString(3, staff.getPhone());
            pstmt.setString(4, staff.getEmail());
            pstmt.setString(5, staff.getShift());
            pstmt.setString(6, staff.getJoinDate());
            
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<Staff> getAllStaff() {
        List<Staff> staffList = new ArrayList<>();
        String sql = "SELECT id, name, position, phone, email, shift, joinDate, performanceRating, status FROM staff ORDER BY name";
        
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                Staff staff = new Staff();
                staff.setId(rs.getInt("id"));
                staff.setName(rs.getString("name"));
                staff.setPosition(rs.getString("position"));
                staff.setPhone(rs.getString("phone"));
                staff.setEmail(rs.getString("email"));
                staff.setShift(rs.getString("shift"));
                staff.setJoinDate(rs.getString("joinDate"));
                staff.setPerformanceRating(rs.getDouble("performanceRating"));
                staff.setStatus(rs.getString("status"));
                staffList.add(staff);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return staffList;
    }

    public Staff getStaffById(int id) {
        String sql = "SELECT id, name, position, phone, email, shift, joinDate, performanceRating, status FROM staff WHERE id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                Staff staff = new Staff();
                staff.setId(rs.getInt("id"));
                staff.setName(rs.getString("name"));
                staff.setPosition(rs.getString("position"));
                staff.setPhone(rs.getString("phone"));
                staff.setEmail(rs.getString("email"));
                staff.setShift(rs.getString("shift"));
                staff.setJoinDate(rs.getString("joinDate"));
                staff.setPerformanceRating(rs.getDouble("performanceRating"));
                staff.setStatus(rs.getString("status"));
                return staff;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return null;
    }

    public boolean updateStaff(Staff staff) {
        String sql = "UPDATE staff SET name = ?, position = ?, phone = ?, email = ?, shift = ? WHERE id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, staff.getName());
            pstmt.setString(2, staff.getPosition());
            pstmt.setString(3, staff.getPhone());
            pstmt.setString(4, staff.getEmail());
            pstmt.setString(5, staff.getShift());
            pstmt.setInt(6, staff.getId());
            
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean deleteStaff(int id) {
        String sql = "DELETE FROM staff WHERE id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
