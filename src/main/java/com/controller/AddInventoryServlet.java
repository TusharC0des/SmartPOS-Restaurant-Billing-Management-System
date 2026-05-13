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

@WebServlet("/addInventoryServlet")
public class AddInventoryServlet extends HttpServlet {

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
            String itemName = jsonRequest.get("itemName").getAsString();
            String category = jsonRequest.get("category").getAsString();
            String currentQuantity = jsonRequest.get("currentQuantity").getAsString();
            String minQuantity = jsonRequest.get("minQuantity").getAsString();
            double unitPrice = jsonRequest.get("unitPrice").getAsDouble();

            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/mahalaxmiDB",
                "root",
                "admin"
            );

            String sql = "INSERT INTO inventory (itemName, category, currentQuantity, minQuantity, unitPrice, lastUpdated) " +
                        "VALUES (?, ?, ?, ?, ?, NOW())";
            
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, itemName);
            pstmt.setString(2, category);
            pstmt.setString(3, currentQuantity);
            pstmt.setString(4, minQuantity);
            pstmt.setDouble(5, unitPrice);

            int result = pstmt.executeUpdate();

            JsonObject response_json = new JsonObject();
            response_json.addProperty("success", result > 0);
            response_json.addProperty("message", result > 0 ? "Stock item added successfully" : "Failed to add stock item");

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
