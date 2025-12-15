<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<html>
<head>
    <title>Login Page</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #e3f2fd;
            margin: 0;
        }

        /* 🔹 Header Styling */
        header {
            background-color: #1565c0;
            color: white;
            padding: 15px 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        header h1 {
            margin: 0;
            font-size: 20px;
        }

        header a {
            text-decoration: none;
            background-color: white;
            color: #1565c0;
            padding: 8px 15px;
            border-radius: 6px;
            font-weight: bold;
            transition: 0.3s;
        }

        header a:hover {
            background-color: #f1f1f1;
        }

        /* 🔹 Center Login Box */
        .page-wrapper {
            display: flex;
            justify-content: center;
            align-items: center;
            height: calc(100vh - 60px); /* leave space for header */
        }

        .login-container {
            background-color: #ffffff;
            padding: 30px 40px;
            border-radius: 10px;
            box-shadow: 0px 6px 15px rgba(0, 0, 0, 0.2);
            width: 360px;
        }

        .login-container h2 {
            text-align: center;
            margin-bottom: 25px;
            color: #1565c0;
        }

        label {
            display: block;
            margin-bottom: 6px;
            color: #333;
            font-weight: bold;
        }

        input[type="text"], input[type="email"], input[type="password"] {
            width: 100%;
            padding: 10px;
            margin-bottom: 18px;
            border: 1px solid #bdbdbd;
            border-radius: 6px;
            box-sizing: border-box;
        }

        button {
            width: 100%;
            background-color: #1565c0;
            color: white;
            padding: 12px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 16px;
            transition: 0.3s;
        }

        button:hover {
            background-color: #0d47a1;
        }
    </style>
</head>
<body>
    <!-- 🔹 Header with Home Button -->
    <header>
        <h1>Student Portal</h1>
        <a href="Home.jsp">Home</a>
    </header>

    <div class="page-wrapper">
        <div class="login-container">
            <h2>Student Portal Login</h2>
            <form action="LoginServlet" method="post">
                <label for="fullname">Username:</label>
                <input type="text" name="fullname" id="fullname" required />

                <label for="email">Email:</label>
                <input type="email" name="email" id="email" required />

                <button type="submit">Login</button>
            </form>
        </div>
    </div>
</body>
</html>
