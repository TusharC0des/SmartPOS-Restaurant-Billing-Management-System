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

@WebServlet("/getReportDataServlet")
public class GetReportDataServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json;charset=UTF-8");
        PrintWriter out = response.getWriter();

        try {
            String type = request.getParameter("type");
            String date = request.getParameter("date");

            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/mahalaxmiDB",
                "root",
                "admin"
            );

            JsonObject report = new JsonObject();
            
            // Get payment breakdown
            String paymentSql = "SELECT SUM(CASE WHEN paymentMethod='cash' THEN totalAmount ELSE 0 END) as cash, " +
                               "SUM(CASE WHEN paymentMethod='upi' THEN totalAmount ELSE 0 END) as upi, " +
                               "SUM(totalAmount) as total, COUNT(*) as orders " +
                               "FROM orders WHERE DATE(orderDate) = ?";
            
            PreparedStatement paymentStmt = conn.prepareStatement(paymentSql);
            paymentStmt.setString(1, date);
            ResultSet paymentRs = paymentStmt.executeQuery();

            if (paymentRs.next()) {
                double cash = paymentRs.getDouble("cash");
                double upi = paymentRs.getDouble("upi");
                report.addProperty("cashAmount", cash);
                report.addProperty("upiAmount", upi);
                report.addProperty("totalRevenue", cash + upi);
                report.addProperty("totalOrders", paymentRs.getInt("orders"));
            }

            // Get orders by session
            String sessionSql = "SELECT " +
                               "SUM(CASE WHEN HOUR(orderDate) >= 8 AND HOUR(orderDate) < 12 THEN 1 ELSE 0 END) as breakfast, " +
                               "SUM(CASE WHEN HOUR(orderDate) >= 12 AND HOUR(orderDate) < 15 THEN 1 ELSE 0 END) as lunch, " +
                               "SUM(CASE WHEN HOUR(orderDate) >= 16 AND HOUR(orderDate) < 20 THEN 1 ELSE 0 END) as evening " +
                               "FROM orders WHERE DATE(orderDate) = ?";
            
            PreparedStatement sessionStmt = conn.prepareStatement(sessionSql);
            sessionStmt.setString(1, date);
            ResultSet sessionRs = sessionStmt.executeQuery();

            if (sessionRs.next()) {
                report.addProperty("breakfast", sessionRs.getInt("breakfast"));
                report.addProperty("lunch", sessionRs.getInt("lunch"));
                report.addProperty("evening", sessionRs.getInt("evening"));
            }

            out.print(report.toString());

            paymentRs.close();
            paymentStmt.close();
            sessionRs.close();
            sessionStmt.close();
            conn.close();

        } catch (Exception e) {
            e.printStackTrace();
            out.print("{}");
        }
    }
}
