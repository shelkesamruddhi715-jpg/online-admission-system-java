<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Online Student Admission System</title>
    <link rel="stylesheet" href="styles.css">
    <!-- Optional Bootstrap (can be removed if only using custom CSS) -->
    <!-- <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css"> -->
</head>
<body>

<!-- Navigation Bar -->
<header>
    <div class="navbar">
        <div class="logo">PROF. RAMKRISHNA MORE COLLEGE </div>
        <ul class="nav-links">
            <li><a href="Home.jsp">Home</a></li>
            <li><a href="about.jsp">About</a></li>
            <li><a href="Courses.jsp">Courses</a></li>
            <li><a href="apply.jsp">Apply</a></li>
            <li><a href="login.jsp">Login</a></li>
            <li><a href="contact.jsp">Contact</a></li>
            <li><a href="adminLogin.jsp">Admin</a></li>
        </ul>
    </div>
</header>

<!-- Hero Section -->
<section class="hero">
    <div class="hero-content">
     <marquee behavior="scroll" direction="left" scrollamount="6" style="background-color: #f2f2f2; color: #004080; padding: 10px; font-weight: bold;"> <h1>WELCOME TO PROF. RAMKRISHNA MORE COLLEGE,AKURDI</h1></marquee>  
        <p>Admissions are now open for the academic year 2025–2026.</p>
         
        <a class="btn" href="apply.jsp">Apply Now</a>
    </div>
</section>

<!-- Notices Section -->
<!-- Notices Section -->
<section class="notices">
    <div class="container">
        <h2>Latest Notices</h2>
        <ul>
            <li>📢 Entrance Exam on October 10th</li>
            <li>📝 Application Deadline: November 15th</li>
            <li>💼 Counselling starts: December 5th</li>
        </ul>
    </div>
</section>


<!-- Footer -->
<footer>
    <p>Contact: admin@abccollege.edu | Phone: 123-456-7890</p>
    <p>&copy; 2025 ABC College. All rights reserved.</p>
</footer>

</body>
</html>
