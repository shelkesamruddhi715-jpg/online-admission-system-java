<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard - Student Applications</title>
    <link rel="stylesheet" href="adminDashboard.css">
</head>
<body>
    <header>
        <h2>Admin Dashboard - Student Applications</h2>
        <nav>
            <a href="Home.jsp" class="home-btn">🏠 Home</a>
        </nav>
    </header>

    <section>
        <table border="1" cellpadding="10" cellspacing="0">
            <tr>
                <th>ID</th>
                <th>Full Name</th>
                <th>Email</th>
                <th>DOB</th>
                <th>Gender</th>
                <th>Address</th>
                <th>Mobile</th>
                <th>Course</th>
                <th>Status</th>
                <th>Action</th>
            </tr>

            <%
                Connection conn = null;
                Statement stmt = null;
                ResultSet rs = null;

                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/admission_db", "root", "root");
                    stmt = conn.createStatement();
                    rs = stmt.executeQuery("SELECT * FROM student121");

                    while (rs.next()) {
            %>
                        <tr>
                            <td><%= rs.getInt("id") %></td>
                            <td><%= rs.getString("fullname") %></td>
                            <td><%= rs.getString("email") %></td>
                            <td><%= rs.getDate("dob") %></td>
                            <td><%= rs.getString("gender") %></td>
                            <td><%= rs.getString("address") %></td>
                            <td><%= rs.getString("mobile") %></td>
                            <td><%= rs.getString("course") %></td>
                            <td><%= rs.getString("status") == null ? "Pending" : rs.getString("status") %></td>
                            <td>
                                <form action="UpdateStatusServlet" method="post" style="display:inline;">
                                    <input type="hidden" name="id" value="<%= rs.getInt("id") %>">
                                    <input type="hidden" name="status" value="Approved">
                                    <button type="submit">Approve</button>
                                </form>

                                <form action="UpdateStatusServlet" method="post" style="display:inline;">
                                    <input type="hidden" name="id" value="<%= rs.getInt("id") %>">
                                    <input type="hidden" name="status" value="Rejected">
                                    <button type="submit">Reject</button>
                                </form>
                            </td>
                        </tr>
            <%
                    }
                } catch (Exception e) {
                    out.println("<tr><td colspan='10'>Error: " + e.getMessage() + "</td></tr>");
                } finally {
                    try { if (rs != null) rs.close(); } catch (Exception ignored) {}
                    try { if (stmt != null) stmt.close(); } catch (Exception ignored) {}
                    try { if (conn != null) conn.close(); } catch (Exception ignored) {}
                }
            %>
        </table>
    </section>
</body>
</html>
