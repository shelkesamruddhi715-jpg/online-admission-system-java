<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Apply for Admission - Prof.Ramkrishna More College</title>
    <link rel="stylesheet" href="apply.css">
</head>
<body>
<header>
    <div class="navbar">
        <div class="logo">Prof.Ramkrishna More  College</div>
        <ul class="nav-links">
            <li><a href="Home.jsp">Home</a></li>
            <li><a href="apply.jsp" class="active">Apply</a></li>
            <li><a href="login.jsp">Login</a></li>
        </ul>
    </div>
</header>


<section class="form-section">
    <div class="form-container">
        <h2>Student Admission Form</h2>

       <form action="${pageContext.request.contextPath}/ApplyServlet" method="post">

            <label>Full Name:</label>
            <input type="text" name="fullname" required>

            <label>Email:</label>
            <input type="email" name="email" required>

            <label>Date of Birth:</label>
            <input type="date" name="dob" required>

            <label>Gender:</label>
            <select name="gender" required>
                <option value="">--Select--</option>
                <option>Male</option>
                <option>Female</option>
                <option>Other</option>
            </select>

            <label>Address:</label>
            <textarea name="address" required></textarea>

            <label>Mobile Number:</label>
            <input type="tel" name="mobile" pattern="[0-9]{10}" required>

            <label>Select Course:</label>
            <select name="course" required>
                <option value="">--Select Course--</option>
                <option>B.Sc</option>
                <option>B.Com</option>
                <option>B.A</option>
                <option>BCA</option>
                <option>M.Sc</option>
            </select>

            <button type="submit" class="btn">Submit Application</button>
        </form>
    </div>
</section>

</body>
</html>
