<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Student Course Management System</title>

<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    body {
        font-family: Arial, sans-serif;
        background: #eef2f5;
        padding: 40px 20px;
    }

    .container {
        max-width: 650px;
        margin: auto;
        background: white;
        padding: 35px;
        border-radius: 15px;
        box-shadow: 0 4px 15px rgba(0,0,0,0.15);
        text-align: center;
        animation: fadeIn .4s ease;
    }

    h1 {
        background: linear-gradient(135deg, #4a90e2, #357ab8);
        color: white;
        padding: 18px;
        border-radius: 10px;
        font-size: 26px;
        margin-bottom: 25px;
        box-shadow: 0 3px 10px rgba(0,0,0,0.2);
    }

    p {
        font-size: 18px;
        color: #333;
        margin-bottom: 25px;
    }

    a.dashboard-btn {
        display: inline-block;
        padding: 12px 20px;
        background: #4a90e2;
        color: white;
        font-size: 16px;
        text-decoration: none;
        border-radius: 8px;
        transition: 0.3s;
        box-shadow: 0 3px 10px rgba(0,0,0,0.15);
    }

    a.dashboard-btn:hover {
        background: #357ab8;
        transform: scale(1.05);
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(10px); }
        to { opacity: 1; transform: translateY(0px); }
    }
</style>
</head>

<body>

<div class="container">
    <h1>Student Course Management System</h1>

    <p>Tomcat & JSP are running successfully 🎉</p>

    <a href="dashboard.jsp" class="dashboard-btn">Go to Dashboard ➜</a>
</div>

</body>
</html>
