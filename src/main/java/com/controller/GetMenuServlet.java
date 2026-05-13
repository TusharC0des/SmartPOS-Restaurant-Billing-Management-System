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

@WebServlet("/getMenuServlet")
public class GetMenuServlet extends HttpServlet {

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

            String sql = "SELECT id, itemName, category, price, description, imagePath FROM menu ORDER BY id";
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery(sql);

            JsonArray jsonArray = new JsonArray();

            while (rs.next()) {
                JsonObject item = new JsonObject();
                item.addProperty("id", rs.getInt("id"));
                item.addProperty("itemName", rs.getString("itemName"));
                item.addProperty("category", rs.getString("category"));
                item.addProperty("price", rs.getDouble("price"));
                item.addProperty("description", rs.getString("description"));
                item.addProperty("imagePath", rs.getString("imagePath"));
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
