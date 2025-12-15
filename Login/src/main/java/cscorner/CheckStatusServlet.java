package cscorner;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/CheckStatusServlet")
public class CheckStatusServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        out.println("<!DOCTYPE html><html><head><title>Status Result</title>");
        out.println("<link rel='stylesheet' href='checkStatus.css'>"); // Optional if you extract CSS
        out.println("</head><body>");
        out.println("<div class='status-container'>");
        out.println("<h2>Application Status</h2>");

        try (Connection conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/admission_db", "root", "root");
             PreparedStatement stmt = conn.prepareStatement(
                "SELECT status FROM student121 WHERE email = ?")) {

            stmt.setString(1, email);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                String status = rs.getString("status");
                String cssClass = status.equalsIgnoreCase("Approved") ? "approved"
                                : status.equalsIgnoreCase("Rejected") ? "rejected"
                                : "pending";

                out.println("<div class='status-message " + cssClass + "'>");
                out.println("Your Application Status: <strong>" + status + "</strong>");
                out.println("</div>");
            } else {
                out.println("<div class='status-message rejected'>");
                out.println("No application found with this email.");
                out.println("</div>");
            }

        } catch (Exception e) {
            out.println("<div class='status-message rejected'>");
            out.println("Error checking status. Please try again later.");
            out.println("</div>");
            e.printStackTrace();
        }

        out.println("<br><a href='Home.jsp'>Back</a>");
        out.println("</div></body></html>");
    }
}
