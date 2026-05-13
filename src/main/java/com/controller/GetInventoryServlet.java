package com.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import com.google.gson.JsonArray;
import com.google.gson.JsonObject;


@WebServlet("/getInventoryServlet")
public class GetInventoryServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json;charset=UTF-8");
        PrintWriter out = response.getWriter();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/mahalaxmiDB",
                "root",
                "admin"
            );

            String sql = "SELECT id, itemName, category, currentQuantity, minQuantity, unitPrice, lastUpdated FROM inventory ORDER BY itemName";
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery(sql);

            JsonArray jsonArray = new JsonArray();

            while (rs.next()) {
                String currentQty = rs.getString("currentQuantity");
                String minQty = rs.getString("minQuantity");
                
                double currentNum = parseQuantityNumber(currentQty);
                double minNum = parseQuantityNumber(minQty);
                double stockPercentage = minNum > 0 ? (currentNum / minNum) * 100 : 0;
                stockPercentage = Math.min(stockPercentage, 100);

                String status = "in";
                if (currentNum <= 0) {
                    status = "out";
                } else if (currentNum < minNum) {
                    status = "low";
                }

                JsonObject item = new JsonObject();
                item.addProperty("id", rs.getInt("id"));
                item.addProperty("itemName", rs.getString("itemName"));
                item.addProperty("category", rs.getString("category"));
                item.addProperty("currentQuantity", currentQty);
                item.addProperty("minQuantity", minQty);
                item.addProperty("unitPrice", rs.getDouble("unitPrice"));
                item.addProperty("totalValue", currentNum * rs.getDouble("unitPrice"));
                item.addProperty("stockPercentage", stockPercentage);
                item.addProperty("status", status);
                item.addProperty("lastUpdated", formatTimeAgo(rs.getTimestamp("lastUpdated")));

                jsonArray.add(item);
            }

            out.print(jsonArray.toString());

            rs.close();
            stmt.close();
            conn.close();

        } catch (Exception e) {
            e.printStackTrace();
            out.print("[]");
        }
    }

    private double parseQuantityNumber(String quantity) {
        try {
            return Double.parseDouble(quantity.replaceAll("[^0-9.]", ""));
        } catch (Exception e) {
            return 0;
        }
    }

    private String formatTimeAgo(Timestamp timestamp) {
        if (timestamp == null) return "Never";
        LocalDateTime time = timestamp.toLocalDateTime();
        LocalDateTime now = LocalDateTime.now();
        
        long minutes = java.time.temporal.ChronoUnit.MINUTES.between(time, now);
        long hours = java.time.temporal.ChronoUnit.HOURS.between(time, now);
        long days = java.time.temporal.ChronoUnit.DAYS.between(time, now);

        if (minutes < 60) return minutes + " mins ago";
        if (hours < 24) return hours + " hrs ago";
        if (days < 7) return days + " days ago";
        
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("MMM d");
        return time.format(formatter);
    }
}
