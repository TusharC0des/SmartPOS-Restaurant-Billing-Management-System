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
import java.time.temporal.ChronoUnit;
import com.google.gson.JsonArray;
import com.google.gson.JsonObject;

@WebServlet("/getKitchenOrdersServlet")
public class GetKitchenOrdersServlet extends HttpServlet {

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

            String sql = "SELECT o.id, o.orderType, o.tableNumber, o.status, o.isDelayed, o.orderDate, " +
                        "oi.itemId, oi.quantity, m.itemName, oi.kitchenNotes " +
                        "FROM orders o " +
                        "LEFT JOIN order_items oi ON o.id = oi.orderId " +
                        "LEFT JOIN menu m ON oi.itemId = m.id " +
                        "WHERE o.status IN ('pending', 'preparing', 'ready') " +
                        "ORDER BY o.orderDate ASC";

            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery(sql);

            JsonArray ordersArray = new JsonArray();
            JsonObject currentOrder = null;
            int lastOrderId = -1;

            while (rs.next()) {
                int orderId = rs.getInt("id");

                if (orderId != lastOrderId) {
                    if (currentOrder != null) {
                        ordersArray.add(currentOrder);
                    }

                    long minutes = 0;
                    try {
                        Timestamp orderDate = rs.getTimestamp("orderDate");
                        if (orderDate != null) {
                            minutes = ChronoUnit.MINUTES.between(
                                orderDate.toLocalDateTime(),
                                LocalDateTime.now()
                            );
                        }
                    } catch (Exception e) {
                        minutes = 0;
                    }

                    currentOrder = new JsonObject();
                    currentOrder.addProperty("id", orderId);
                    currentOrder.addProperty("orderType", rs.getString("orderType") != null ? rs.getString("orderType") : "dine-in");
                    currentOrder.addProperty("tableNumber", rs.getInt("tableNumber"));
                    currentOrder.addProperty("status", rs.getString("status"));
                    currentOrder.addProperty("isDelayed", rs.getBoolean("isDelayed"));
                    currentOrder.addProperty("waitTime", minutes);
                    currentOrder.add("items", new JsonArray());

                    lastOrderId = orderId;
                }

                if (rs.getString("itemName") != null) {
                    JsonObject item = new JsonObject();
                    item.addProperty("itemId", rs.getInt("itemId"));
                    item.addProperty("quantity", rs.getInt("quantity"));
                    item.addProperty("itemName", rs.getString("itemName"));
                    item.addProperty("kitchenNotes", rs.getString("kitchenNotes") != null ? rs.getString("kitchenNotes") : "");
                    currentOrder.getAsJsonArray("items").add(item);
                }
            }

            if (currentOrder != null) {
                ordersArray.add(currentOrder);
            }

            out.print(ordersArray.toString());

            rs.close();
            stmt.close();
            conn.close();

        } catch (Exception e) {
            e.printStackTrace();
            out.print("[]");
        }
    }
}
