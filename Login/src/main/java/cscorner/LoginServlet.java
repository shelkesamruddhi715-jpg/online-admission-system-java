package cscorner;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Redirect GET requests to login.jsp
        response.sendRedirect("login.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        String fullname = request.getParameter("fullname"); // from login.jsp
        String email = request.getParameter("email");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/admission_db", "root", "root");

            PreparedStatement ps = con.prepareStatement(
                "SELECT fullname FROM student121 WHERE fullname=? AND email=?"
            );
            ps.setString(1, fullname);
            ps.setString(2, email);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                // ✅ Forward to checkStatus.jsp with student name
                request.setAttribute("studentName", rs.getString("fullname"));
                request.setAttribute("studentEmail", email);
                RequestDispatcher rd = request.getRequestDispatcher("checkStatus.jsp");
                rd.forward(request, response);
            } else {
                out.println("<div style='text-align:center;margin-top:50px;'>");
                out.println("<h3 style='color:red;'>Login Failed! Invalid credentials.</h3>");
                out.println("<a href='login.jsp'>Try Again</a>");
                out.println("</div>");
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
            out.println("<h3>Error: " + e.getMessage() + "</h3>");
        }
    }
}
