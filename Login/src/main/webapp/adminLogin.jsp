<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Login - Admission System</title>
    <link rel="stylesheet" href="adminLogin.css">
</head>
<body>
<header>
    <div class="navbar">
        <div class="logo">Admin Panel</div>
    </div>
</header>

<section class="form-section">
    <div class="form-container">
        <h2>Admin Login</h2>
        
        <!-- Show error if wrong credentials -->
        <%
            String error = request.getParameter("error");
            if ("1".equals(error)) {
        %>
            <div class="error-message">Invalid Username or Password</div>
        <%
            }
        %>

        <form action="AdminLoginServlet" method="post">
            <label>Username:</label>
            <input type="text" name="username" required>

            <label>Password:</label>
            <input type="password" name="password" required>

            <button type="submit" class="btn">Login</button>
        </form>
    </div>
</section>
</body>
</html>
