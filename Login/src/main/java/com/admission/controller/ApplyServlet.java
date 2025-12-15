package com.admission.controller;

import java.io.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.sql.*;
import jakarta.servlet.annotation.WebServlet;

@WebServlet("/ApplyServlet")
public class ApplyServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String fullname = request.getParameter("fullname");
        String email = request.getParameter("email");
        String dob = request.getParameter("dob");
        String gender = request.getParameter("gender");
        String address = request.getParameter("address");
        String mobile = request.getParameter("mobile");
        String course = request.getParameter("course");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/admission_db", "root", "root");

            String sql = "INSERT INTO student121(fullname, email, dob, gender, address, mobile, course) VALUES (?, ?, ?, ?, ?, ?, ?)";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, fullname);
            stmt.setString(2, email);
            stmt.setDate(3, java.sql.Date.valueOf(dob)); // ✅ FIX HERE
            stmt.setString(4, gender);
            stmt.setString(5, address);
            stmt.setString(6, mobile);
            stmt.setString(7, course);


            int rows = stmt.executeUpdate();

            response.setContentType("text/html");
            PrintWriter out = response.getWriter();
            if (rows > 0) {
                // Success → forward to success.jsp
                request.setAttribute("studentName", fullname); // optional, pass data
                request.getRequestDispatcher("success.jsp").forward(request, response);
            } else {
                // Failure → forward to error.jsp
                request.getRequestDispatcher("error.jsp").forward(request, response);
            }

            stmt.close();
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}

