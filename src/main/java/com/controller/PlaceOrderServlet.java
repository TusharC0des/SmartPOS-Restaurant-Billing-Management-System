package com.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.*;
import java.sql.*;

import com.google.gson.*;

@WebServlet("/placeOrderServlet")
public class PlaceOrderServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json;charset=UTF-8");
        PrintWriter out = response.getWriter();

        try {
            // Read JSON body
            StringBuilder sb = new StringBuilder();
            String line;
            BufferedReader reader = request.getReader();
            while ((line = reader.readLine()) != null) sb.append(line);

            JsonObject body      = JsonParser.parseString(sb.toString()).getAsJsonObject();
            String paymentMethod = body.get("paymentMethod").getAsString();
            String orderType     = body.get("orderType").getAsString();
            double totalAmount   = body.get("totalAmount").getAsDouble();
            JsonArray items      = body.getAsJsonArray("items");

            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/mahalaxmiDB",
                    "root",
                    "admin"
            );
            conn.setAutoCommit(false);

            // 1. Insert into orders
            String orderSql = "INSERT INTO orders (totalAmount, paymentMethod, orderType, status) VALUES (?, ?, ?, 'pending')";
            PreparedStatement orderStmt = conn.prepareStatement(orderSql, Statement.RETURN_GENERATED_KEYS);
            orderStmt.setDouble(1, totalAmount);
            orderStmt.setString(2, paymentMethod);
            orderStmt.setString(3, orderType);
            orderStmt.executeUpdate();

            // Get generated order ID
            int orderId = 0;
            ResultSet rs = orderStmt.getGeneratedKeys();
            if (rs.next()) orderId = rs.getInt(1);

            // 2. Insert each item into order_items
            String itemSql = "INSERT INTO order_items (orderId, itemId, quantity, price) VALUES (?, ?, ?, ?)";
            PreparedStatement itemStmt = conn.prepareStatement(itemSql);

            for (JsonElement el : items) {
                JsonObject item = el.getAsJsonObject();
                itemStmt.setInt(1, orderId);
                itemStmt.setInt(2, item.get("id").getAsInt());
                itemStmt.setInt(3, item.get("qty").getAsInt());
                itemStmt.setDouble(4, item.get("price").getAsDouble());
                itemStmt.addBatch();
            }
            itemStmt.executeBatch();

            conn.commit();

            itemStmt.close();
            orderStmt.close();
            conn.close();

            JsonObject result = new JsonObject();
            result.addProperty("success", true);
            result.addProperty("orderId", orderId);
            out.print(result.toString());

        } catch (Exception e) {
            e.printStackTrace();
            JsonObject error = new JsonObject();
            error.addProperty("success", false);
            error.addProperty("message", "Error: " + e.getMessage());
            out.print(error.toString());
        }
    }
}