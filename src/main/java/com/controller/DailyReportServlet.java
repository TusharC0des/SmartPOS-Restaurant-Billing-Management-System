package com.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.*;
import java.sql.*;
import java.time.LocalDate;
import com.google.gson.*;

@WebServlet("/dailyReportServlet")
public class DailyReportServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json;charset=UTF-8");
        PrintWriter out = response.getWriter();

        String from = request.getParameter("from");
        String to   = request.getParameter("to");

        // Default: today
        if (from == null || from.isEmpty()) from = LocalDate.now().toString();
        if (to   == null || to.isEmpty())   to   = LocalDate.now().toString();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/mahalaxmiDB", "root", "admin"
            );

            JsonObject result = new JsonObject();

            // ── 1. SUMMARY STATS ──
            String statsSql = """
                SELECT
                    COUNT(*)                                      AS totalOrders,
                    COALESCE(SUM(totalAmount), 0)                 AS totalRevenue,
                    COALESCE(AVG(totalAmount), 0)                 AS avgOrderValue,
                    SUM(CASE WHEN status='completed' THEN 1 END)  AS completedOrders,
                    SUM(CASE WHEN status='pending'   THEN 1 END)  AS pendingOrders
                FROM orders
                WHERE DATE(orderDate) BETWEEN ? AND ?
            """;
            PreparedStatement statsStmt = conn.prepareStatement(statsSql);
            statsStmt.setString(1, from);
            statsStmt.setString(2, to);
            ResultSet statsRs = statsStmt.executeQuery();
            if (statsRs.next()) {
                result.addProperty("totalOrders",     statsRs.getInt("totalOrders"));
                result.addProperty("totalRevenue",    statsRs.getDouble("totalRevenue"));
                result.addProperty("avgOrderValue",   statsRs.getDouble("avgOrderValue"));
                result.addProperty("completedOrders", statsRs.getInt("completedOrders"));
                result.addProperty("pendingOrders",   statsRs.getInt("pendingOrders"));
            }

            // ── 2. REVENUE PER DAY (bar chart) ──
            String dailySql = """
                SELECT DATE(orderDate) AS day, COALESCE(SUM(totalAmount),0) AS revenue
                FROM orders
                WHERE DATE(orderDate) BETWEEN ? AND ?
                GROUP BY DATE(orderDate)
                ORDER BY DATE(orderDate)
            """;
            PreparedStatement dailyStmt = conn.prepareStatement(dailySql);
            dailyStmt.setString(1, from);
            dailyStmt.setString(2, to);
            ResultSet dailyRs = dailyStmt.executeQuery();
            JsonArray dailyLabels  = new JsonArray();
            JsonArray dailyRevenue = new JsonArray();
            while (dailyRs.next()) {
                dailyLabels.add(dailyRs.getString("day"));
                dailyRevenue.add(dailyRs.getDouble("revenue"));
            }
            result.add("dailyLabels",  dailyLabels);
            result.add("dailyRevenue", dailyRevenue);

            // ── 3. ORDERS BY PAYMENT METHOD (pie) ──
            String paymentSql = """
                SELECT paymentMethod, COUNT(*) AS cnt
                FROM orders
                WHERE DATE(orderDate) BETWEEN ? AND ?
                GROUP BY paymentMethod
            """;
            PreparedStatement payStmt = conn.prepareStatement(paymentSql);
            payStmt.setString(1, from);
            payStmt.setString(2, to);
            ResultSet payRs = payStmt.executeQuery();
            JsonArray payLabels = new JsonArray();
            JsonArray payCounts = new JsonArray();
            while (payRs.next()) {
                payLabels.add(payRs.getString("paymentMethod"));
                payCounts.add(payRs.getInt("cnt"));
            }
            result.add("paymentLabels", payLabels);
            result.add("paymentCounts", payCounts);

            // ── 4. ORDERS BY TYPE (pie) ──
            String typeSql = """
                SELECT orderType, COUNT(*) AS cnt
                FROM orders
                WHERE DATE(orderDate) BETWEEN ? AND ?
                GROUP BY orderType
            """;
            PreparedStatement typeStmt = conn.prepareStatement(typeSql);
            typeStmt.setString(1, from);
            typeStmt.setString(2, to);
            ResultSet typeRs = typeStmt.executeQuery();
            JsonArray typeLabels = new JsonArray();
            JsonArray typeCounts = new JsonArray();
            while (typeRs.next()) {
                typeLabels.add(typeRs.getString("orderType"));
                typeCounts.add(typeRs.getInt("cnt"));
            }
            result.add("typeLabels", typeLabels);
            result.add("typeCounts", typeCounts);

            // ── 5. RECENT ORDERS TABLE ──
            String recentSql = """
                SELECT id, totalAmount, paymentMethod, orderType, status, orderDate
                FROM orders
                WHERE DATE(orderDate) BETWEEN ? AND ?
                ORDER BY orderDate DESC
                LIMIT 20
            """;
            PreparedStatement recentStmt = conn.prepareStatement(recentSql);
            recentStmt.setString(1, from);
            recentStmt.setString(2, to);
            ResultSet recentRs = recentStmt.executeQuery();
            JsonArray recentOrders = new JsonArray();
            while (recentRs.next()) {
                JsonObject o = new JsonObject();
                o.addProperty("id",            recentRs.getInt("id"));
                o.addProperty("totalAmount",   recentRs.getDouble("totalAmount"));
                o.addProperty("paymentMethod", recentRs.getString("paymentMethod"));
                o.addProperty("orderType",     recentRs.getString("orderType"));
                o.addProperty("status",        recentRs.getString("status"));
                o.addProperty("orderDate",     recentRs.getString("orderDate"));
                recentOrders.add(o);
            }
            result.add("recentOrders", recentOrders);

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