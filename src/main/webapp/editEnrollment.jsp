<%@ page import="java.sql.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    int id = Integer.parseInt(request.getParameter("id"));

    int currentStudent = 0;
    int currentCourse = 0;

    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection conn = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/student_course_db",
        "root",
        "humera"
    );

    PreparedStatement ps = conn.prepareStatement(
        "SELECT student_id, course_id FROM enrollments WHERE id = ?"
    );
    ps.setInt(1, id);
    ResultSet rs = ps.executeQuery();

    if (rs.next()) {
        currentStudent = rs.getInt("student_id");
        currentCourse = rs.getInt("course_id");
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Enrollment</title>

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
        min-height: 100vh;
    }

    .container {
        width: 100%;
        max-width: 420px;
        background: #fff;
        padding: 30px 25px;
        border-radius: 15px;
        box-shadow: 0 6px 18px rgba(0,0,0,0.12);
        animation: fadeIn .3s ease-in-out;
    }

    @keyframes fadeIn {
        from { opacity:0; transform:translateY(10px); }
        to { opacity:1; transform:translateY(0); }
    }

    h2 {
        text-align: center;
        color: #333;
        margin-bottom: 20px;
        font-size: 22px;
        font-weight: 600;
    }

    label {
        display: block;
        margin-top: 15px;
        font-weight: 600;
        color: #555;
        font-size: 14px;
    }

    select {
        width: 100%;
        padding: 10px;
        margin-top: 6px;
        border: 1px solid #ccc;
        border-radius: 8px;
        background: #fdfdfd;
        font-size: 14px;
    }

    .btn-save {
        width: 100%;
        background: #4a90e2;
        color: white;
        border: none;
        padding: 12px;
        border-radius: 10px;
        font-size: 16px;
        margin-top: 20px;
        font-weight: 600;
        cursor: pointer;
        transition: 0.25s;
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
        text-decoration:none;
        font-size:14px;
    }

    .back-link:hover {
        color:#000;
    }
</style>

</head>
<body>

<div class="container">

    <h2>✏ Edit Enrollment</h2>

    <form action="updateEnrollment" method="post">

        <input type="hidden" name="id" value="<%= id %>">

        <label>Select Student</label>
        <select name="student_id">
            <%
                Statement st1 = conn.createStatement();
                ResultSet srs = st1.executeQuery("SELECT id, name FROM students");
                while (srs.next()) {
            %>
                <option value="<%= srs.getInt("id") %>"
                    <%= (srs.getInt("id") == currentStudent) ? "selected" : "" %>>
                    <%= srs.getString("name") %>
                </option>
            <% } 
               srs.close(); st1.close(); %>
        </select>

        <label>Select Course</label>
        <select name="course_id">
            <%
                Statement st2 = conn.createStatement();
                ResultSet crs = st2.executeQuery("SELECT id, course_name FROM courses");
                while (crs.next()) {
            %>
                <option value="<%= crs.getInt("id") %>"
                    <%= (crs.getInt("id") == currentCourse) ? "selected" : "" %>>
                    <%= crs.getString("course_name") %>
                </option>
            <% } 
               crs.close(); st2.close(); %>
        </select>

        <button type="submit" class="btn-save">💾 Update Enrollment</button>

    </form>

    <a href="enrollments.jsp" class="back-link">⬅ Back to Enrollments</a>

</div>

</body>
</html>

<%
    conn.close();
%>

