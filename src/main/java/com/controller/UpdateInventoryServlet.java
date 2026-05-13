package com.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import com.google.gson.JsonObject;
import com.google.gson.JsonParser;

@WebServlet("/updateInventoryServlet")
public class UpdateInventoryServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json;charset=UTF-8");
        PrintWriter out = response.getWriter();

        try {
            StringBuilder sb = new StringBuilder();
            String line;
            java.io.BufferedReader reader = request.getReader();
            while ((line = reader.readLine()) != null) {
                sb.append(line);
            }

            JsonObject jsonRequest = JsonParser.parseString(sb.toString()).getAsJsonObject();
            int itemId = jsonRequest.get("itemId").getAsInt();
            String quantity = jsonRequest.get("quantity").getAsString();

            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/mahalaxmiDB",
                "root",
                "admin"
            );

            String sql = "UPDATE inventory SET currentQuantity = ?, lastUpdated = NOW() WHERE id = ?";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, quantity);
            pstmt.setInt(2, itemId);

            int result = pstmt.executeUpdate();

            JsonObject response_json = new JsonObject();
            response_json.addProperty("success", result > 0);
            response_json.addProperty("message", result > 0 ? "Inventory updated successfully" : "Failed to update inventory");

            out.print(response_json.toString());

            pstmt.close();
            conn.close();

        } catch (Exception e) {
            e.printStackTrace();
            JsonObject error = new JsonObject();
            error.addProperty("success", false);
            error.addProperty("message", "Error: " + e.getMessage());
            out.print(error.toString());
        }
    }
}
