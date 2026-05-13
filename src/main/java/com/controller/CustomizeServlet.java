package com.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/customizeServlet")
public class CustomizeServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String itemId = request.getParameter("itemId");
        String itemName = request.getParameter("itemName");
        String basePriceStr = request.getParameter("basePrice");
        String quantityStr = request.getParameter("quantity");
        String kitchenNotes = request.getParameter("kitchenNotes");

        // Validation
        if (itemId == null || itemId.trim().isEmpty() ||
            itemName == null || itemName.trim().isEmpty() ||
            basePriceStr == null || basePriceStr.trim().isEmpty() ||
            quantityStr == null || quantityStr.trim().isEmpty()) {
            
            request.setAttribute("error", "Invalid item details!");
            request.getRequestDispatcher("index.jsp").forward(request, response);
            return;
        }

        double basePrice;
        int quantity;
        
        try {
            basePrice = Double.parseDouble(basePriceStr);
            quantity = Integer.parseInt(quantityStr);
            
            if (basePrice <= 0 || quantity < 1) {
                throw new NumberFormatException("Invalid values");
            }
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid price or quantity!");
            request.getRequestDispatcher("index.jsp").forward(request, response);
            return;
        }

        double totalPrice = basePrice * quantity;

        // Create order item
        Map<String, Object> orderItem = new HashMap<>();
        orderItem.put("itemId", itemId);
        orderItem.put("itemName", itemName);
        orderItem.put("basePrice", basePrice);
        orderItem.put("quantity", quantity);
        orderItem.put("totalPrice", totalPrice);
        orderItem.put("kitchenNotes", kitchenNotes != null ? kitchenNotes.trim() : "");

        // Get or create bucket from session
        HttpSession session = request.getSession();
        @SuppressWarnings("unchecked")
        List<Map<String, Object>> bucket = (List<Map<String, Object>>) session.getAttribute("bucket");
        
        if (bucket == null) {
            bucket = new ArrayList<>();
        }

        bucket.add(orderItem);
        session.setAttribute("bucket", bucket);

        response.sendRedirect(request.getContextPath() + "/index.jsp?msg=Item added successfully");
    }
}
