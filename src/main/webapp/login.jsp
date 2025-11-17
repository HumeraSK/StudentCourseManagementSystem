<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Login</title>

<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    body {
        font-family: Arial, sans-serif;
        background: #eef2f5;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        padding: 20px;
    }

    .login-card {
        background: white;
        width: 350px;
        padding: 30px;
        border-radius: 15px;
        box-shadow: 0 4px 18px rgba(0,0,0,0.15);
        animation: fadeIn 0.4s ease;
        text-align: center;
    }

    h2 {
        background: linear-gradient(135deg, #4a90e2, #357ab8);
        color: white;
        padding: 12px;
        border-radius: 8px;
        margin-bottom: 25px;
        font-size: 22px;
        box-shadow: 0 3px 10px rgba(0,0,0,0.1);
    }

    input {
        width: 100%;
        padding: 12px;
        margin: 10px 0;
        border: 1px solid #ccc;
        border-radius: 6px;
        font-size: 15px;
    }

    button {
        width: 100%;
        padding: 12px;
        background: #4a90e2;
        color: white;
        border: none;
        border-radius: 8px;
        font-size: 16px;
        cursor: pointer;
        margin-top: 10px;
        transition: 0.3s;
    }

    button:hover {
        background: #357ab8;
        transform: scale(1.05);
    }

    .error {
        color: #d9534f;
        font-size: 14px;
        margin-top: 10px;
        min-height: 20px;
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(10px); }
        to { opacity: 1; transform: translateY(0); }
    }
</style>

</head>
<body>

    <div class="login-card">
        <h2>Admin Login</h2>

        <form action="adminLogin" method="post">

            <input type="text" name="username" placeholder="Username" required>

            <input type="password" name="password" placeholder="Password" required>

            <button type="submit">Login</button>

            <p class="error">
                <%= request.getAttribute("errorMessage") != null ? request.getAttribute("errorMessage") : "" %>
            </p>

        </form>
    </div>

</body>
</html>

