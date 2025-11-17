<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student List</title>

<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: Arial, sans-serif;
    }

    body {
        background: #f2f4f7;
        padding: 20px;
    }

    .container {
        max-width: 1100px;
        margin: auto;
        background: #fff;
        padding: 20px;
        border-radius: 12px;
        box-shadow: 0 4px 14px rgba(0,0,0,0.1);
    }

    h2 {
        text-align: center;
        margin-bottom: 20px;
        color: #333;
        font-size: 26px;
        font-weight: bold;
    }

    .top-btn {
        display: inline-block;
        background: #28a745;
        padding: 10px 16px;
        color: white;
        text-decoration: none;
        border-radius: 6px;
        font-size: 15px;
        margin-bottom: 15px;
        transition: 0.3s;
    }

    .top-btn:hover {
        background: #1f7a36;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 10px;
        border-radius: 8px;
        overflow: hidden;
    }

    th {
        background: #007bff;
        color: white;
        padding: 12px;
        text-align: left;
        font-size: 15px;
    }

    td {
        padding: 12px;
        border-bottom: 1px solid #eee;
        font-size: 14px;
        background: #fff;
    }

    tr:nth-child(even) td {
        background: #f8f9fb;
    }

    .btn-edit {
        background: #17a2b8;
        padding: 6px 12px;
        color: #fff;
        border-radius: 5px;
        text-decoration: none;
        margin-right: 6px;
        font-size: 13px;
        transition: 0.3s;
    }

    .btn-edit:hover {
        background: #0f7687;
    }

    .btn-delete {
        background: #dc3545;
        padding: 6px 12px;
        color: #fff;
        border-radius: 5px;
        text-decoration: none;
        font-size: 13px;
        transition: 0.3s;
    }

    .btn-delete:hover {
        background: #b52a37;
    }

    .msg-success {
        background: #d4edda;
        color: #155724;
        padding: 14px;
        border-radius: 6px;
        margin-bottom: 15px;
        border-left: 5px solid #28a745;
        font-size: 15px;
    }

    .back-btn {
        display: inline-block;
        margin-top: 20px;
        padding: 10px 15px;
        background: gray;
        color: white;
        text-decoration: none;
        border-radius: 6px;
        transition: 0.3s;
    }

    .back-btn:hover {
        background: #222;
    }

    /* ----------------------- RESPONSIVE DESIGN ---------------------- */

    @media (max-width: 600px) {
        table, thead, tbody, th, td, tr {
            display: block;
        }

        th {
            display: none;
        }

        tr {
            margin-bottom: 15px;
            background: #fff;
            padding: 10px;
            border-radius: 8px;
            box-shadow: 0 2px 6px rgba(0,0,0,0.1);
        }

        td {
            display: flex;
            justify-content: space-between;
            padding: 8px 10px;
            border: none;
            border-bottom: 1px solid #eee;
        }

        td:last-child {
            border-bottom: none;
        }

        td::before {
            content: attr(data-label);
            font-weight: bold;
            color: #333;
        }

        .btn-edit, .btn-delete {
            display: inline-block;
            margin-top: 8px;
        }
    }
</style>
</head>

<body>

<div class="container">

   

<%
    String success = request.getParameter("success");
    if ("1".equals(success)) {
%>
    <div class="msg-success">✔ Student added successfully!</div>
<%
    }
%>

    <a href="addStudentForm.jsp" class="top-btn">➕ Add New Student</a>

    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Email</th>
            <th>Phone</th>
            <th>Actions</th>
        </tr>

<%
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/student_course_db", "root", "humera");

        Statement st = con.createStatement();
        ResultSet rs = st.executeQuery("SELECT * FROM students");

        while (rs.next()) {
%>

<tr>
    <td data-label="ID"><%= rs.getInt("id") %></td>
    <td data-label="Name"><%= rs.getString("name") %></td>
    <td data-label="Email"><%= rs.getString("email") %></td>
    <td data-label="Phone"><%= rs.getString("phone") %></td>
    <td data-label="Actions">
        <a class="btn-edit" href="editStudent.jsp?id=<%= rs.getInt("id") %>">Edit</a>

        <a class="btn-delete"
            href="deleteStudent?id=<%= rs.getInt("id") %>"
            onclick="return confirm('Are you sure you want to delete this student?');">
            Delete
        </a>
    </td>
</tr>

<%
        }
        con.close();
    } catch (Exception e) {
        out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
    }
%>

    </table>

    <a href="dashboard.jsp" class="back-btn">⬅ Back to Dashboard</a>

</div>

</body>
</html>


