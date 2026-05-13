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

@WebServlet("/deleteStaffServlet")
public class DeleteStaffServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json;charset=UTF-8");
        PrintWriter out = response.getWriter();

        try {
            int staffId = Integer.parseInt(request.getParameter("id"));

            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/mahalaxmiDB",
                "root",
                "admin"
            );

            String sql = "DELETE FROM staff WHERE id = ?";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, staffId);

            int result = pstmt.executeUpdate();

            JsonObject response_json = new JsonObject();
            response_json.addProperty("success", result > 0);
            response_json.addProperty("message", result > 0 ? "Staff member deleted successfully" : "Failed to delete staff member");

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
