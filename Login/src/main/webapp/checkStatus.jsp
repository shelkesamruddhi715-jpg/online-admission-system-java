<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*" %>
<html>
<head>
    <title>Check Application Status</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f0f4f8;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }
        .status-box {
            background: #fff;
            padding: 30px 40px;
            border-radius: 12px;
            box-shadow: 0px 6px 15px rgba(0,0,0,0.2);
            text-align: center;
            max-width: 400px;
        }
        .status-box h2 {
            color: #1565c0;
            margin-bottom: 20px;
        }
        .status-message {
            font-size: 18px;
            margin-top: 10px;
            padding: 12px;
            border-radius: 6px;
        }
        .approved {
            background: #c8e6c9;
            color: #2e7d32;
        }
        .rejected {
            background: #ffcdd2;
            color: #c62828;
        }
        .pending {
            background: #fff9c4;
            color: #f57f17;
        }
    </style>
</head>
<body>
    <div class="status-box">
        <h2>Application Status</h2>
        <%
            String fullname = (String) request.getAttribute("studentName");
            String email = (String) request.getAttribute("studentEmail");

            if (fullname != null && email != null) {
                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    Connection con = DriverManager.getConnection(
                        "jdbc:mysql://localhost:3306/admission_db", "root", "root");

                    PreparedStatement ps = con.prepareStatement(
                        "SELECT status FROM student121 WHERE fullname=? AND email=?"
                    );
                    ps.setString(1, fullname);
                    ps.setString(2, email);

                    ResultSet rs = ps.executeQuery();

                    if (rs.next()) {
                        String status = rs.getString("status");

                        if ("Approved".equalsIgnoreCase(status)) {
        %>
                            <div class="status-message approved">Congratulations <b><%= fullname %></b>! 🎉<br>Your application is <b>Approved</b>.</div>
        <%
                        } else if ("Rejected".equalsIgnoreCase(status)) {
        %>
                            <div class="status-message rejected">Sorry <b><%= fullname %></b>, your application has been <b>Rejected</b>.</div>
        <%
                        } else {
        %>
                            <div class="status-message pending">Hello <b><%= fullname %></b>, your application status is still <b>Pending</b>.</div>
        <%
                        }
                    } else {
        %>
                        <div class="status-message rejected">No application record found for <%= fullname %>.</div>
        <%
                    }
                    rs.close();
                    ps.close();
                    con.close();

                } catch (Exception e) {
        %>
                    <div class="status-message rejected">Error: <%= e.getMessage() %></div>
        <%
                }
            } else {
        %>
                <div class="status-message pending">No student information received. Please <a href="login.jsp">login</a> again.</div>
        <%
            }
        %>
    </div>
</body>
</html>
