package com.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.*;

@WebServlet("/loginServlet")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String username = request.getParameter("username");
            String password = request.getParameter("password");
            String rememberMe = request.getParameter("rememberMe");

            // Validate inputs
            if (username == null || username.trim().isEmpty() || 
                password == null || password.trim().isEmpty()) {
                response.sendRedirect(request.getContextPath() + "/login.jsp?error=Username and password are required");
                return;
            }

            // Database connection
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/mahalaxmiDB",
                "root",
                "admin"
            );

            // Check admin credentials
            String sql = "SELECT id, name, email FROM admin WHERE username = ? AND password = ?";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, username);
            pstmt.setString(2, password);

            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                // Login successful
                HttpSession session = request.getSession();
                session.setAttribute("adminId", rs.getInt("id"));
                session.setAttribute("adminName", rs.getString("name"));
                session.setAttribute("adminEmail", rs.getString("email"));
                session.setMaxInactiveInterval(30 * 60); // 30 minutes

                // Remember me functionality
                if ("on".equals(rememberMe)) {
                    jakarta.servlet.http.Cookie usernameCookie = new jakarta.servlet.http.Cookie("username", username);
                    usernameCookie.setMaxAge(7 * 24 * 60 * 60); // 7 days
                    response.addCookie(usernameCookie);
                }

                response.sendRedirect(request.getContextPath() + "/index.jsp");
            } else {
                // Login failed
                response.sendRedirect(request.getContextPath() + "/login.jsp?error=Invalid username or password");
            }

            rs.close();
            pstmt.close();
            conn.close();

        } catch (Exception e) {
            e.printStackTrace();
            try {
                response.sendRedirect(request.getContextPath() + "/login.jsp?error=Database error: " + e.getMessage());
            } catch (IOException ex) {
                ex.printStackTrace();
            }
        }
    }
}
