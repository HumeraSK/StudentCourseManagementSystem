<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>

<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: "Segoe UI", Arial, sans-serif;
    }

    body {
        background: #eef2f7;
        display: flex;
        align-items: center;
        justify-content: center;
        min-height: 100vh;
        padding: 20px;
    }

    .dashboard {
        background: #fff;
        width: 100%;
        max-width: 380px;
        padding: 35px 25px;
        border-radius: 18px;
        box-shadow: 0 6px 18px rgba(0,0,0,0.12);
        text-align: center;
        animation: fadeIn 0.3s ease-in-out;
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(10px); }
        to { opacity: 1; transform: translateY(0); }
    }

    h2 {
        font-size: 22px;
        color: #333;
        margin-bottom: 8px;
    }

    p {
        color: #666;
        font-size: 14px;
        margin-bottom: 25px;
    }

    .emoji {
        font-size: 48px;
        margin-bottom: 12px;
    }

    .btn {
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 8px;

        width: 100%;
        padding: 12px;
        margin: 10px 0;

        background: #4a90e2;
        color: white;
        border-radius: 10px;
        font-size: 15px;
        text-decoration: none;
        font-weight: 600;

        box-shadow: 0 3px 10px rgba(74,144,226,0.3);
        transition: 0.25s;
    }

    .btn:hover {
        background: #357ac8;
        transform: scale(1.04);
    }

    .logout-btn {
        background: #e74c3c !important;
        box-shadow: 0 3px 10px rgba(231,76,60,0.3);
    }

    .logout-btn:hover {
        background: #c0392b !important;
    }
</style>

</head>
<body>

<div class="dashboard">
    <div class="emoji">🎓</div>

    <h2>Welcome, Admin!</h2>
    <p>You have successfully logged in.</p>

    <a href="students.jsp" class="btn">👩‍🎓 Manage Students</a>
    <a href="courses.jsp" class="btn">📘 Manage Courses</a>
    <a href="enrollments.jsp" class="btn">🧾 View Enrollments</a>
    <a href="login.jsp" class="btn logout-btn">🚪 Logout</a>
</div>

</body>
</html>

