<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<title>Manage Students</title>

<style>
    * { margin:0; padding:0; box-sizing:border-box; font-family:Arial, sans-serif; }

    body { background:#f2f4f7; padding:20px; }

    h2 {
        background:#007bff;
        color:white;
        padding:14px;
        font-size:22px;
        text-align:center;
        border-radius:8px;
        margin-bottom:20px;
    }

    /* ---------- CARD FORM ---------- */
    .card {
        max-width:450px;
        background:white;
        padding:20px;
        border-radius:12px;
        margin:auto;
        margin-bottom:30px;
        box-shadow:0 4px 14px rgba(0,0,0,0.1);
    }

    label { font-weight:bold; font-size:14px; display:block; margin-top:10px; }

    input {
        width:100%;
        padding:10px;
        margin-top:5px;
        border:1px solid #ccc;
        border-radius:6px;
        font-size:14px;
    }

    button {
        width:100%;
        margin-top:15px;
        padding:10px;
        background:#007bff;
        border:none;
        border-radius:6px;
        color:white;
        cursor:pointer;
        font-size:15px;
        transition:0.3s;
    }

    button:hover { background:#005fc7; }

    /* ---------- SUCCESS + ERROR MESSAGES ---------- */
    .msg {
        padding:14px;
        border-radius:6px;
        margin-bottom:20px;
        font-weight:bold;
        max-width:600px;
        margin:auto;
        text-align:center;
    }
    .success { background:#d4edda; color:#155724; border-left:5px solid #28a745; }
    .error { background:#f8d7da; color:#721c24; border-left:5px solid #dc3545; }

    /* ---------- INCLUDED TABLE AREA ---------- */
    .list-container {
        max-width:1100px;
        margin:auto;
        margin-top:20px;
    }

    /* ---------- BACK BUTTON ---------- */
    .back-btn {
        display:block;
        width:fit-content;
        margin:25px auto;
        padding:10px 15px;
        background:#555;
        color:white;
        text-decoration:none;
        border-radius:6px;
        transition:0.3s;
    }
    .back-btn:hover { background:#000; }

</style>
</head>

<body>

<!-- SUCCESS OR ERROR MESSAGE -->
<%
    if (request.getParameter("success") != null) {
%>
        <div class="msg success">✔ Student deleted successfully!</div>
<%
    }
    if (request.getParameter("error") != null) {
%>
        <div class="msg error"><%= request.getParameter("error") %></div>
<%
    }
%>

<h2>Manage Students</h2>

<!-- ADD STUDENT FORM CARD -->
<div class="card">
    <form action="addStudent" method="post">

        <label>Name:</label>
        <input type="text" name="name" required>

        <label>Email:</label>
        <input type="email" name="email" required>

        <label>Phone:</label>
        <input type="text" name="phone">

        <button type="submit">Add Student</button>
    </form>
</div>

<h2>Student List</h2>

<!-- Responsive & Clean Table Wrapper -->
<div class="list-container">
    <jsp:include page="studentList.jsp" />
</div>

<a href="dashboard.jsp" class="back-btn"> Back to Dashboard</a>

</body>
</html>


