<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>DB Test</title>

<style>
    * { margin:0; padding:0; box-sizing:border-box; font-family:Arial, sans-serif; }

    body {
        background:#f2f4f7;
        display:flex;
        justify-content:center;
        align-items:center;
        height:100vh;
        padding:20px;
    }

    .card {
        width:350px;
        background:white;
        padding:25px;
        border-radius:12px;
        text-align:center;
        box-shadow:0 4px 14px rgba(0,0,0,0.1);
    }

    h2 {
        margin-bottom:20px;
        color:#007bff;
        font-size:22px;
    }

    a.test-btn {
        display:inline-block;
        padding:12px 16px;
        background:#007bff;
        color:white;
        border-radius:6px;
        text-decoration:none;
        font-size:15px;
        transition:0.3s;
    }

    a.test-btn:hover {
        background:#005fc7;
    }
</style>

</head>
<body>

<div class="card">
    <h2>Testing MySQL Connection</h2>
    <a class="test-btn" href="testdb">Click here to test DB connection</a>
</div>

</body>
</html>
