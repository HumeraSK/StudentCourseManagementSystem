<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<title>Manage Courses</title>

<meta name="viewport" content="width=device-width, initial-scale=1.0">

<style>
    body {
        font-family: Arial;
        background:#f4f7fa;
        padding:20px;
    }

    h2 {
        background:#4a90e2;
        color:white;
        padding:15px;
        text-align:center;
        border-radius:8px;
    }

    /* SUCCESS & ERROR MESSAGES */
    .msg {
        padding:12px;
        margin-bottom:20px;
        border-radius:5px;
        font-weight:bold;
    }
    .success { background:#d4edda; color:#155724; }
    .error { background:#f8d7da; color:#721c24; }

    /* TABLE */
    table {
        width:100%;
        background:white;
        border-collapse:collapse;
        border-radius:10px;
        overflow:hidden;
        margin-top:25px;
        box-shadow:0 4px 12px rgba(0,0,0,0.1);
    }

    th {
        background:#4a90e2;
        color:white;
        padding:12px;
        font-size:16px;
    }

    td {
        padding:12px;
        border-bottom:1px solid #eee;
    }

    tr:nth-child(even) { background:#f2f8ff; }

    /* BUTTONS */
    .btn-edit {
        background:#17a2b8;
        padding:6px 12px;
        color:white;
        border-radius:5px;
        font-size:14px;
        text-decoration:none;
        margin-right:5px;
    }
    .btn-edit:hover { background:#11707f; }

    .btn-delete {
        background:#dc3545;
        padding:6px 12px;
        color:white;
        border-radius:5px;
        font-size:14px;
        text-decoration:none;
    }
    .btn-delete:hover { background:#b52a37; }

    .add-btn {
        display:inline-block;
        margin-top:20px;
        padding:10px 15px;
        background:#27ae60;
        color:white;
        text-decoration:none;
        border-radius:5px;
        font-size:15px;
    }
    .add-btn:hover { background:#1e8d4b; }

    .back-btn {
        display:inline-block;
        margin-top:20px;
        padding:10px 15px;
        background:#777;
        color:white;
        border-radius:5px;
        text-decoration:none;
        font-size:15px;
    }
    .back-btn:hover { background:#000; }

    /* MOBILE RESPONSIVE */
    @media (max-width: 600px) {
        table, th, td {
            font-size:14px;
        }

        th, td {
            padding:8px;
        }

        .btn-edit, .btn-delete {
            padding:5px 8px;
            font-size:12px;
        }

        .add-btn, .back-btn {
            width:100%;
            text-align:center;
            padding:12px;
            font-size:16px;
        }
    }

</style>

</head>
<body>

<h2>Manage Courses</h2>

<!-- SUCCESS / ERROR MESSAGES -->
<%
    if (request.getParameter("success") != null) {
%>
    <div class="msg success">✔ Course deleted successfully!</div>
<%
    }
    if (request.getParameter("error") != null) {
%>
    <div class="msg error"><%= request.getParameter("error") %></div>
<%
    }
%>

<table>
<tr>
    <th>ID</th>
    <th>Course Name</th>
    <th>Duration</th>
    <th>Description</th>
    <th>Actions</th>
</tr>

<%
    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection conn = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/student_course_db","root","humera");

    Statement st = conn.createStatement();
    ResultSet rs = st.executeQuery("SELECT * FROM courses");

    while(rs.next()) {
%>

<tr>
    <td><%= rs.getInt("id") %></td>
    <td><%= rs.getString("course_name") %></td>
    <td><%= rs.getString("duration") %></td>
    <td><%= rs.getString("description") %></td>

    <td>
        <a class="btn-edit" href="editCourse.jsp?id=<%= rs.getInt("id") %>">Edit</a>
        <a class="btn-delete"
           href="deleteCourse?id=<%= rs.getInt("id") %>"
           onclick="return confirm('Delete this course?');">
           Delete
        </a>
    </td>
</tr>

<%
    }
    conn.close();
%>

</table>

<a href="addCourse.jsp" class="add-btn">Add New Course</a>
<a href="dashboard.jsp" class="back-btn">Back to Dashboard</a>

</body>
</html>


