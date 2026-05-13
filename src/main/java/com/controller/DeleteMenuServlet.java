
package com.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.*;
import java.sql.*;
import com.google.gson.*;

@WebServlet("/deleteMenuServlet")
public class DeleteMenuServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json;charset=UTF-8");
        PrintWriter out = response.getWriter();

        try {
            StringBuilder sb = new StringBuilder();
            String line;
            BufferedReader reader = request.getReader();
            while ((line = reader.readLine()) != null) sb.append(line);

            JsonObject body = JsonParser.parseString(sb.toString()).getAsJsonObject();
            int id = body.get("id").getAsInt();

            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/mahalaxmiDB", "root", "admin"
            );

            PreparedStatement stmt = conn.prepareStatement("DELETE FROM menu WHERE id=?");
            stmt.setInt(1, id);
            int rows = stmt.executeUpdate();

            stmt.close();
            conn.close();

            JsonObject result = new JsonObject();
            result.addProperty("success", rows > 0);
            result.addProperty("message", rows > 0 ? "Item deleted" : "Delete failed");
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