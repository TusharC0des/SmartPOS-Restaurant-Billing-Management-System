package com.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import com.google.gson.JsonArray;
import com.google.gson.JsonObject;

@WebServlet("/getTopItemsServlet")
public class GetTopItemsServlet extends HttpServlet {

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

            String sql = "SELECT m.itemName, m.imagePath, COUNT(oi.id) as unitsSold, " +
                        "SUM(oi.quantity * oi.price) as revenue " +
                        "FROM order_items oi " +
                        "JOIN menu m ON oi.itemId = m.id " +
                        "JOIN orders o ON oi.orderId = o.id " +
                        "WHERE DATE(o.orderDate) = CURDATE() " +
                        "GROUP BY oi.itemId " +
                        "ORDER BY unitsSold DESC " +
                        "LIMIT 3";

            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery(sql);

            JsonArray jsonArray = new JsonArray();

            while (rs.next()) {
                JsonObject item = new JsonObject();
                item.addProperty("itemName", rs.getString("itemName"));
                item.addProperty("imagePath", rs.getString("imagePath"));
                item.addProperty("unitsSold", rs.getInt("unitsSold"));
                item.addProperty("revenue", rs.getDouble("revenue"));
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
}
