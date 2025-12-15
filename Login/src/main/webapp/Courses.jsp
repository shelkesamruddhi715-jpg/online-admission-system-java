<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Available Courses</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f7fb;
            margin: 0;
            padding: 0;
        }

        header {
            background: #1565c0;
            color: white;
            padding: 15px 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        header h1 {
            margin: 0;
            font-size: 22px;
        }

        header a {
            text-decoration: none;
            background: white;
            color: #1565c0;
            padding: 8px 15px;
            border-radius: 6px;
            font-weight: bold;
            transition: 0.3s;
        }

        header a:hover {
            background: #f1f1f1;
        }

        .container {
            max-width: 1100px;
            margin: 40px auto;
            padding: 0 20px;
        }

        .course-card {
            background: #fff;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            padding: 20px;
            margin-bottom: 20px;
        }

        .course-card h2 {
            color: #1565c0;
            margin-top: 0;
        }

        .course-details {
            margin: 12px 0;
            line-height: 1.6;
        }

        .apply-btn {
            display: inline-block;
            background: #1565c0;
            color: white;
            padding: 10px 18px;
            text-decoration: none;
            border-radius: 6px;
            transition: 0.3s;
        }

        .apply-btn:hover {
            background: #0d47a1;
        }
    </style>
</head>
<body>
    <header>
        <h1>Prof. Ramkrishna More College - Courses</h1>
        <a href="Home.jsp">Home</a>
    </header>

    <div class="container">
        <!-- M.Com -->
        <div class="course-card">
            <h2>M.Com - Master of Commerce</h2>
            <div class="course-details">
                Fees: ₹7,000 | Duration: 2 Years | Seats: 120 | Exams: -
            </div>
            <a href="apply.jsp" class="apply-btn">Apply Now</a>
        </div>

        <!-- B.A. -->
        <div class="course-card">
            <h2>B.A. - Bachelor of Arts</h2>
            <div class="course-details">
                Fees: ₹3,000 | Duration: 3 Years | Seats: 360 | Exams: Maharashtra HSC, CBSE 12th
            </div>
            <a href="apply.jsp" class="apply-btn">Apply Now</a>
        </div>

        <!-- Ph.D. -->
        <div class="course-card">
            <h2>Ph.D. in Economics and Geography</h2>
            <div class="course-details">
                Fees: ₹7,000 | Duration: 5 Years | Seats: - | Exams: -
            </div>
            <a href="apply.jsp" class="apply-btn">Apply Now</a>
        </div>

        <div class="course-card">
            <h2>Ph.D. in Commerce</h2>
            <div class="course-details">
                Fees: ₹9,900 | Duration: 3 Years | Seats: - | Exams: -
            </div>
            <a href="apply.jsp" class="apply-btn">Apply Now</a>
        </
