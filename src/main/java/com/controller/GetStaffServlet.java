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

@WebServlet("/getStaffServlet")
public class GetStaffServlet extends HttpServlet {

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

            String sql = "SELECT id, name, position, phone, email, shift, joinDate, performanceRating, status FROM staff ORDER BY name";
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery(sql);

            JsonArray jsonArray = new JsonArray();

            while (rs.next()) {
                JsonObject staff = new JsonObject();
                staff.addProperty("id", rs.getInt("id"));
                staff.addProperty("name", rs.getString("name"));
                staff.addProperty("position", rs.getString("position"));
                staff.addProperty("phone", rs.getString("phone"));
                staff.addProperty("email", rs.getString("email"));
                staff.addProperty("shift", rs.getString("shift"));
                staff.addProperty("joinDate", rs.getString("joinDate"));
                staff.addProperty("rating", rs.getDouble("performanceRating"));
                staff.addProperty("status", rs.getString("status") != null ? rs.getString("status") : "offline");

                jsonArray.add(staff);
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
