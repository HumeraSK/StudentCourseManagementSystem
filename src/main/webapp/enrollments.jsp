<%@ page import="java.sql.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<title>Manage Enrollments</title>

<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    body {
        font-family: Arial, sans-serif;
        background: #eef2f5;
        padding: 20px;
    }

    h2 {
        background: #4a90e2;
        padding: 15px;
        color: white;
        text-align: center;
        border-radius: 10px;
        margin-bottom: 25px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.12);
        max-width: 600px;
        margin-left: auto;
        margin-right: auto;
    }

    .card {
        max-width: 600px;
        background: white;
        padding: 25px;
        border-radius: 12px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        margin: 0 auto 35px;
        animation: fadeIn .3s ease;
    }

    label {
        font-weight: bold;
        display: block;
        margin-top: 10px;
        color: #333;
    }

    select {
        width: 100%;
        padding: 12px;
        margin-top: 6px;
        border-radius: 6px;
        border: 1px solid #ccc;
        font-size: 15px;
        transition: 0.2s;
    }

    select:focus {
        border-color: #4a90e2;
        outline: none;
        box-shadow: 0 0 4px rgba(74,144,226,0.4);
    }

    button {
        width: 100%;
        margin-top: 15px;
        padding: 12px;
        background: #4a90e2;
        color: white;
        border: none;
        border-radius: 6px;
        font-size: 16px;
        cursor: pointer;
        transition: 0.3s;
    }

    button:hover {
        background: #357ab8;
        transform: scale(1.03);
    }

    table {
        width: 100%;
        max-width: 900px;
        margin: auto;
        border-collapse: collapse;
        background: white;
        border-radius: 12px;
        overflow: hidden;
        box-shadow: 0 4px 12px rgba(0,0,0,0.12);
    }

    th {
        background: #4a90e2;
        color: white;
        padding: 14px;
        text-align: left;
    }

    td {
        padding: 14px;
        border-bottom: 1px solid #eee;
        font-size: 15px;
    }

    tr:nth-child(even) { background: #f2f8ff; }

    .btn-edit {
        background: #17a2b8;
        padding: 6px 12px;
        color: white;
        border-radius: 6px;
        font-size: 14px;
        text-decoration: none;
        transition: 0.3s;
    }
    .btn-edit:hover {
        background: #11707f;
        transform: scale(1.07);
    }

    .btn-delete {
        background: #dc3545;
        padding: 6px 12px;
        color: white;
        border-radius: 6px;
        font-size: 14px;
        text-decoration: none;
        margin-left: 5px;
        transition: 0.3s;
    }
    .btn-delete:hover {
        background: #b52a37;
        transform: scale(1.07);
    }

    .back-btn {
        display: block;
        max-width: 300px;
        margin: 30px auto;
        padding: 12px;
        background: #777;
        color: white;
        text-align: center;
        border-radius: 6px;
        text-decoration: none;
        font-size: 16px;
        transition: 0.3s;
    }
    .back-btn:hover {
        background: #000;
        transform: scale(1.03);
    }

    /* Smooth fade-in animation */
    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(5px); }
        to { opacity: 1; transform: translateY(0); }
    }
</style>
</head>

<body>

<h2>📘 Manage Enrollments</h2>

<%
Connection conn = null;
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    conn = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/student_course_db","root","humera");
%>

<div class="card">
    <form action="enrollStudent" method="post">

        <label>Select Student</label>
        <select name="student_id" required>
            <%
                Statement st1 = conn.createStatement();
                ResultSet srs = st1.executeQuery("SELECT * FROM students");
                while(srs.next()) {
            %>
                <option value="<%= srs.getInt("id") %>">
                    <%= srs.getString("name") %>
                </option>
            <% } %>
        </select>

        <label>Select Course</label>
        <select name="course_id" required>
            <%
                Statement st2 = conn.createStatement();
                ResultSet crs = st2.executeQuery("SELECT * FROM courses");
                while(crs.next()) {
            %>
                <option value="<%= crs.getInt("id") %>">
                    <%= crs.getString("course_name") %>
                </option>
            <% } %>
        </select>

        <button type="submit">Enroll Student</button>
    </form>
</div>

<h2 style="margin-bottom: 20px;">🧾 Enrolled Students</h2>

<table>
    <tr>
        <th>Student</th>
        <th>Course</th>
        <th>Date</th>
        <th>Action</th>
    </tr>

<%
    Statement st3 = conn.createStatement();
    ResultSet rs = st3.executeQuery(
        "SELECT e.id, s.name, c.course_name, e.date_enrolled " +
        "FROM enrollments e " +
        "JOIN students s ON e.student_id=s.id " +
        "JOIN courses c ON e.course_id=c.id"
    );

    while(rs.next()) {
%>
<tr>
    <td><%= rs.getString("name") %></td>
    <td><%= rs.getString("course_name") %></td>
    <td><%= rs.getString("date_enrolled") %></td>

    <td>
        <a class="btn-edit" href="editEnrollment.jsp?id=<%= rs.getInt("id") %>">Edit</a>

        <a class="btn-delete"
           href="deleteEnrollment?id=<%= rs.getInt("id") %>"
           onclick="return confirm('Delete this enrollment?');">Delete</a>
    </td>
</tr>
<%
    }
    conn.close();
} catch(Exception e) { out.println("❌ Error: "+e); }
%>
</table>

<a href="dashboard.jsp" class="back-btn">⬅ Back to Dashboard</a>

</body>
</html>

