<%@ page import="java.sql.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Course</title>

<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: "Segoe UI", Arial, sans-serif;
    }

    body {
        background: #eef2f7;
        padding: 30px;
        display: flex;
        justify-content: center;
        align-items: flex-start;
        min-height: 100vh;
    }

    .container {
        width: 100%;
        max-width: 420px;
        background: #fff;
        padding: 30px 25px;
        border-radius: 15px;
        box-shadow: 0 6px 18px rgba(0,0,0,0.12);
        animation: fadeIn 0.3s ease-in-out;
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(10px); }
        to { opacity: 1; transform: translateY(0); }
    }

    h2 {
        text-align: center;
        color: #333;
        margin-bottom: 20px;
        font-size: 22px;
    }

    label {
        font-size: 14px;
        font-weight: 600;
        color: #555;
        margin-top: 10px;
        display: block;
    }

    input, textarea {
        width: 100%;
        padding: 10px;
        margin-top: 6px;
        border: 1px solid #ccc;
        border-radius: 8px;
        font-size: 14px;
    }

    textarea { resize: none; }

    .btn-save {
        width: 100%;
        background:#4a90e2;
        color:white;
        border:none;
        padding:12px;
        border-radius:10px;
        margin-top:18px;
        font-size:16px;
        font-weight:600;
        cursor:pointer;
        transition:0.25s;
    }

    .btn-save:hover {
        background:#357ac8;
        transform: scale(1.03);
    }

    .back-link {
        text-align:center;
        display:block;
        margin-top:15px;
        color:#444;
        font-size:14px;
        text-decoration:none;
    }

    .back-link:hover {
        color:#000;
    }
</style>

</head>
<body>

<%
    int id = Integer.parseInt(request.getParameter("id"));
    String courseName = "", duration = "", description = "";

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection conn = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/student_course_db", "root", "humera");

        PreparedStatement ps = conn.prepareStatement("SELECT * FROM courses WHERE id = ?");
        ps.setInt(1, id);
        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            courseName = rs.getString("course_name");
            duration = rs.getString("duration");
            description = rs.getString("description");
        }
        conn.close();

    } catch (Exception e) {
        out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
    }
%>

<div class="container">

    <h2>✏ Edit Course</h2>

    <form action="updateCourse" method="post">
        <input type="hidden" name="id" value="<%= id %>">

        <label>Course Name</label>
        <input type="text" name="course_name" value="<%= courseName %>" required>

        <label>Duration</label>
        <input type="text" name="duration" value="<%= duration %>" required>

        <label>Description</label>
        <textarea name="description" rows="4"><%= description %></textarea>

        <button type="submit" class="btn-save">💾 Update Course</button>
    </form>

    <a href="courses.jsp" class="back-link">⬅ Back to Manage Courses</a>

</div>

</body>
</html>

