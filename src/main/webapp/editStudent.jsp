<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Student</title>

<style>
    * {
        box-sizing: border-box;
        margin: 0;
        padding: 0;
    }

    body {
        font-family: Arial, sans-serif;
        background: #eef2f5;
        padding: 20px;
        display: flex;
        justify-content: center;
        align-items: flex-start;
        min-height: 100vh;
    }

    h2 {
        background: #4a90e2;
        color: white;
        padding: 15px;
        border-radius: 10px;
        text-align: center;
        margin-bottom: 25px;
        width: 100%;
        max-width: 450px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.1);
    }

    .form-card {
        background: white;
        width: 100%;
        max-width: 450px;
        padding: 25px;
        border-radius: 12px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.12);
        animation: fadeIn 0.3s ease;
    }

    label {
        font-size: 14px;
        font-weight: 600;
        margin-bottom: 6px;
        display: block;
        color: #333;
    }

    input[type="text"],
    input[type="email"] {
        width: 100%;
        padding: 12px;
        margin-bottom: 18px;
        border: 1px solid #ccc;
        border-radius: 6px;
        font-size: 15px;
        transition: 0.2s;
    }

    input:focus {
        border-color: #4a90e2;
        outline: none;
        box-shadow: 0 0 4px rgba(74,144,226,0.4);
    }

    input[type="submit"] {
        width: 100%;
        padding: 12px;
        background: #4a90e2;
        color: white;
        border: none;
        border-radius: 6px;
        cursor: pointer;
        font-size: 16px;
        font-weight: bold;
        transition: 0.3s;
    }

    input[type="submit"]:hover {
        background: #357ab8;
        transform: scale(1.03);
    }

    .back-btn {
        display: block;
        width: 100%;
        max-width: 450px;
        text-align: center;
        margin: 25px auto 0;
        padding: 12px;
        background: #6c757d;
        color: white;
        border-radius: 6px;
        text-decoration: none;
        font-size: 15px;
        transition: 0.3s;
    }

    .back-btn:hover {
        background: #5a6268;
        transform: scale(1.03);
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(10px); }
        to { opacity: 1; transform: translateY(0); }
    }
</style>

</head>
<body>

<%
int id = Integer.parseInt(request.getParameter("id"));
String name="", email="", phone="";

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/student_course_db", 
        "root", "humera");

    PreparedStatement ps = con.prepareStatement("SELECT * FROM students WHERE id=?");
    ps.setInt(1, id);
    ResultSet rs = ps.executeQuery();

    if (rs.next()) {
        name = rs.getString("name");
        email = rs.getString("email");
        phone = rs.getString("phone");
    }
    con.close();
} catch(Exception e) {
    out.println("❌ Error: " + e.getMessage());
}
%>

<div>
<h2>✏️ Edit Student</h2>

<div class="form-card">
<form action="updateStudent" method="post">
    <input type="hidden" name="id" value="<%= id %>">

    <label>Name</label>
    <input type="text" name="name" value="<%= name %>" required>

    <label>Email</label>
    <input type="email" name="email" value="<%= email %>">

    <label>Phone</label>
    <input type="text" name="phone" value="<%= phone %>">

    <input type="submit" value="Update Student">
</form>
</div>

<a href="students.jsp" class="back-btn">⬅ Back to Student List</a>
</div>

</body>
</html>


