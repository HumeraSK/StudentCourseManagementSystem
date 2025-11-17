<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta charset="UTF-8">
<title>Add Student</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background: #f4f4f4;
        padding: 30px;
    }

    h2 {
        color: #333;
        margin-bottom: 20px;
    }

    form {
        width: 380px;
        background: white;
        padding: 20px;
        border-radius: 10px;
        box-shadow: 0 5px 15px rgba(0,0,0,0.1);
    }

    label {
        font-weight: bold;
        color: #444;
    }

  input[type="text"],
input[type="email"],
select {
    width: 100%;
    padding: 10px;
    border: 1px solid #ccc;
    border-radius: 6px;
    margin-top: 5px;
    margin-bottom: 15px;
    font-size: 14px;
}
  

    input[type="submit"] {
        background: #007bff;
        color: white;
        padding: 10px 15px;
        border: none;
        border-radius: 6px;
        font-size: 16px;
        width: 100%;
        cursor: pointer;
    }

    input[type="submit"]:hover {
        background: #0056b3;
    }

    a.back-btn {
        display: inline-block;
        margin-top: 20px;
        padding: 10px 15px;
        background: gray;
        color: white;
        border-radius: 6px;
        text-decoration: none;
    }

    a.back-btn:hover {
        background: #222;
    }
    
      @media (max-width: 600px) {
    table {
        width: 100%;
        font-size: 14px;
    }

    td, th {
        padding: 6px;
    }

    button, a {
        padding: 8px 10px;
        font-size: 14px;
    }

    .card {
        width: 100%;
        padding: 15px;
    }
}
</style>

</head>
<body>

<h2>➕ Add New Student</h2>

<form action="addStudent" method="post">

    <label>Name:</label><br>
    <input type="text" name="name" required><br>

    <label>Email:</label><br>
    <input type="email" name="email"><br>

    <label>Phone:</label><br>
    <input type="text" name="phone"><br>

    <input type="submit" value="Add Student">
</form>

<a href="studentList.jsp" class="back-btn">⬅ Back to Student List</a>

</body>
</html>

