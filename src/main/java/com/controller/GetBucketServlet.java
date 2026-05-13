package com.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;
import java.util.Map;
import com.google.gson.Gson;

@WebServlet("/getBucketServlet")
public class GetBucketServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json;charset=UTF-8");
        PrintWriter out = response.getWriter();

        try {
            HttpSession session = request.getSession(false);
            
            @SuppressWarnings("unchecked")
            List<Map<String, Object>> bucket = 
                (session != null) ? (List<Map<String, Object>>) session.getAttribute("bucket") : null;

            if (bucket == null) {
                out.print("[]");
            } else {
                Gson gson = new Gson();
                out.print(gson.toJson(bucket));
            }

        } catch (Exception e) {
            e.printStackTrace();
            out.print("[]");
        }
    }
}
