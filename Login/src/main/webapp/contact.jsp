<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Contact Us - Prof. Ramkrishna More College</title>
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
            max-width: 900px;
            margin: 40px auto;
            background: #fff;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0px 6px 15px rgba(0,0,0,0.2);
        }

        h2 {
            color: #1565c0;
            text-align: center;
            margin-bottom: 25px;
        }

        .contact-info {
            line-height: 1.8;
            font-size: 16px;
            margin-bottom: 25px;
        }

        .contact-info strong {
            color: #333;
        }

        .map-container {
            text-align: center;
            margin-top: 20px;
        }

        iframe {
            width: 100%;
            height: 350px;
            border: none;
            border-radius: 8px;
        }
    </style>
</head>
<body>
    <header>
        <h1>Prof. Ramkrishna More College</h1>
        <a href="Home.jsp">Home</a>
    </header>

    <div class="container">
        <h2>Contact Us</h2>
        <div class="contact-info">
            <p><strong>Phone:</strong> 9822913946</p>
            <p><strong>Official Website:</strong> 
                <a href="http://pdearmacs.edu.in/" target="_blank">http://pdearmacs.edu.in/</a>
            </p>
            <p><strong>Address:</strong><br>
                PDEA (Prof. Ramkrishna More Arts, Commerce and Science College)<br>
                Akurdi, Pradhikaran, Near ITER, Sector No. 28,<br>
                Pradhikaran, Nigdi, Akurdi,<br>
                Pune, Maharashtra
            </p>
        </div>

        <div class="map-container">
            <h3>Find Us on Map</h3>
            <iframe 
                src="https://www.google.com/maps?q=Prof+Ramkrishna+More+College+Akurdi+Pune&output=embed"
                allowfullscreen>
            </iframe>
        </div>
    </div>
</body>
</html>
