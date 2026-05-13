package com.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.*;
import java.nio.file.*;
import java.sql.*;
import com.google.gson.*;

@WebServlet("/addMenuServlet")
@MultipartConfig(maxFileSize = 5 * 1024 * 1024) // 5MB max
public class AddMenuServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json;charset=UTF-8");
        PrintWriter out = response.getWriter();

        try {
            String action      = request.getParameter("action");      // "add" or "edit"
            String idParam     = request.getParameter("id");
            String itemName    = request.getParameter("itemName");
            String description = request.getParameter("description");
            String priceParam  = request.getParameter("price");
            String category    = request.getParameter("category");

            double price = Double.parseDouble(priceParam);

            // ── HANDLE IMAGE UPLOAD ──
            Part filePart    = request.getPart("imageFile");
            String imagePath = request.getParameter("existingImage"); // fallback for edit

            if (filePart != null && filePart.getSize() > 0) {
                String fileName    = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
                String uploadDir   = getServletContext().getRealPath("/img/");
                File   uploadFolder = new File(uploadDir);
                if (!uploadFolder.exists()) uploadFolder.mkdirs();

                // Save file
                String savedName = System.currentTimeMillis() + "_" + fileName;
                filePart.write(uploadDir + File.separator + savedName);
                imagePath = savedName;
            }

            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/mahalaxmidb", "root", "admin"
            );

            JsonObject result = new JsonObject();

            if ("edit".equals(action) && idParam != null) {
                // ── EDIT ──
                int id = Integer.parseInt(idParam);
                String sql;
                PreparedStatement stmt;

                if (imagePath != null && !imagePath.isEmpty()) {
                    sql  = "UPDATE menu SET itemName=?, description=?, price=?, category=?, imagePath=? WHERE id=?";
                    stmt = conn.prepareStatement(sql);
                    stmt.setString(1, itemName);
                    stmt.setString(2, description);
                    stmt.setDouble(3, price);
                    stmt.setString(4, category);
                    stmt.setString(5, imagePath);
                    stmt.setInt(6, id);
                } else {
                    sql  = "UPDATE menu SET itemName=?, description=?, price=?, category=? WHERE id=?";
                    stmt = conn.prepareStatement(sql);
                    stmt.setString(1, itemName);
                    stmt.setString(2, description);
                    stmt.setDouble(3, price);
                    stmt.setString(4, category);
                    stmt.setInt(5, id);
                }

                int rows = stmt.executeUpdate();
                result.addProperty("success", rows > 0);
                result.addProperty("message", rows > 0 ? "Item updated successfully" : "Update failed");
                stmt.close();

            } else {
                // ── ADD ──
                String sql = "INSERT INTO menu (itemName, description, price, category, imagePath) VALUES (?,?,?,?,?)";
                PreparedStatement stmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
                stmt.setString(1, itemName);
                stmt.setString(2, description);
                stmt.setDouble(3, price);
                stmt.setString(4, category);
                stmt.setString(5, imagePath != null ? imagePath : "placeholder.jpg");
                stmt.executeUpdate();

                ResultSet rs = stmt.getGeneratedKeys();
                int newId = 0;
                if (rs.next()) newId = rs.getInt(1);

                result.addProperty("success", true);
                result.addProperty("message", "Item added successfully");
                result.addProperty("newId", newId);
                stmt.close();
            }

            conn.close();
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