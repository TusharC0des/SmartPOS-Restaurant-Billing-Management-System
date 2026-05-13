package com.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.*;
import java.sql.*;
import com.google.gson.*;
import java.nio.file.Paths;

@MultipartConfig
@WebServlet("/staffServlet")
public class StaffServlet extends HttpServlet {

    private Connection getConn() throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/mahalaxmidb", "root", "admin"
        );
    }

    // ── GET: fetch all staff ──
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json;charset=UTF-8");
        PrintWriter out = response.getWriter();

        try (Connection conn = getConn()) {
            String sql = "SELECT * FROM staff ORDER BY id DESC";
            Statement stmt = conn.createStatement();
            ResultSet rs   = stmt.executeQuery(sql);

            JsonArray arr = new JsonArray();
            while (rs.next()) {
                JsonObject o = new JsonObject();
                o.addProperty("id",       rs.getInt("id"));
                o.addProperty("name",     rs.getString("name"));
                o.addProperty("role",     rs.getString("role"));
                o.addProperty("phone",    rs.getString("phone"));
                o.addProperty("salary",   rs.getDouble("salary"));
                o.addProperty("joinDate", rs.getString("joinDate"));
                o.addProperty("status",   rs.getString("status"));
                o.addProperty("photo",    rs.getString("photo"));
                arr.add(o);
            }
            out.print(arr.toString());

        } catch (Exception e) {
            e.printStackTrace();
            out.print("[]");
        }
    }

    // ── POST: add or edit (multipart for photo upload) ──
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json;charset=UTF-8");
        PrintWriter out = response.getWriter();

        try {
            String action    = request.getParameter("action");
            String name      = request.getParameter("name");
            String role      = request.getParameter("role");
            String phone     = request.getParameter("phone");
            double salary    = Double.parseDouble(request.getParameter("salary") != null ? request.getParameter("salary") : "0");
            String joinDate  = request.getParameter("joinDate");
            String status    = request.getParameter("status");
            String idParam   = request.getParameter("id");
            String existingPhoto = request.getParameter("existingPhoto");

            // Handle photo upload
            String photo = (existingPhoto != null && !existingPhoto.isEmpty())
                    ? existingPhoto : "default-staff.jpg";

            Part filePart = request.getPart("photoFile");
            if (filePart != null && filePart.getSize() > 0) {
                String fileName  = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
                String uploadDir = getServletContext().getRealPath("/img/staff/");
                File folder = new File(uploadDir);
                if (!folder.exists()) folder.mkdirs();

                String savedName = System.currentTimeMillis() + "_" + fileName;
                filePart.write(uploadDir + File.separator + savedName);
                photo = "staff/" + savedName;
            }

            Connection conn   = getConn();
            JsonObject result = new JsonObject();

            if ("edit".equals(action) && idParam != null) {
                int id  = Integer.parseInt(idParam);
                String sql = "UPDATE staff SET name=?, role=?, phone=?, salary=?, joinDate=?, status=?, photo=? WHERE id=?";
                PreparedStatement stmt = conn.prepareStatement(sql);
                stmt.setString(1, name);
                stmt.setString(2, role);
                stmt.setString(3, phone);
                stmt.setDouble(4, salary);
                stmt.setString(5, joinDate);
                stmt.setString(6, status);
                stmt.setString(7, photo);
                stmt.setInt(8, id);
                int rows = stmt.executeUpdate();
                result.addProperty("success", rows > 0);
                result.addProperty("message", rows > 0 ? "Staff updated successfully" : "Update failed");
                stmt.close();

            } else {
                String sql = "INSERT INTO staff (name, role, phone, salary, joinDate, status, photo) VALUES (?,?,?,?,?,?,?)";
                PreparedStatement stmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
                stmt.setString(1, name);
                stmt.setString(2, role);
                stmt.setString(3, phone);
                stmt.setDouble(4, salary);
                stmt.setString(5, joinDate);
                stmt.setString(6, status);
                stmt.setString(7, photo);
                stmt.executeUpdate();

                ResultSet rs = stmt.getGeneratedKeys();
                int newId = 0;
                if (rs.next()) newId = rs.getInt(1);

                result.addProperty("success", true);
                result.addProperty("message", "Staff added successfully");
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

    // ── DELETE ──
    protected void doDelete(HttpServletRequest request, HttpServletResponse response)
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

            Connection conn = getConn();
            PreparedStatement stmt = conn.prepareStatement("DELETE FROM staff WHERE id=?");
            stmt.setInt(1, id);
            int rows = stmt.executeUpdate();
            stmt.close();
            conn.close();

            JsonObject result = new JsonObject();
            result.addProperty("success", rows > 0);
            result.addProperty("message", rows > 0 ? "Staff deleted" : "Delete failed");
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
