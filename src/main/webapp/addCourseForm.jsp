<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<meta charset="UTF-8">
<title>Add New Course</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background: #f4f4f4;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        padding: 20px;
    }

    .container {
        background: white;
        padding: 30px;
        width: 400px;
        border-radius: 10px;
        box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        text-align: center;
    }

    h2 {
        color: #333;
        margin-bottom: 20px;
    }

 input, textarea, select {
    width: 100%;
    padding: 10px;
    margin: 10px 0;
    border: 1px solid #ccc;
    border-radius: 6px;
    font-size: 14px;
}
 

    button {
        width: 100%;
        background: #007bff;
        color: white;
        padding: 10px 15px;
        border: none;
        border-radius: 6px;
        cursor: pointer;
        font-size: 16px;
    }

    button:hover {
        background: #0056b3;
    }

    a {
        display: inline-block;
        margin-top: 15px;
        text-decoration: none;
        padding: 10px 15px;
        background: gray;
        color: white;
        border-radius: 6px;
    }

    a:hover {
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

<div class="container">

    <h2>📘 Add New Course</h2>

    <form action="addCourse" method="post">
        <input type="text" name="course_name" placeholder="Course Name" required>
        <input type="text" name="duration" placeholder="Duration (e.g., 3 Months)">
        <textarea name="description" placeholder="Course Description" rows="4"></textarea>
        <button type="submit">Add Course</button>
    </form>

    <a href="courses.jsp">⬅ Back to Courses</a>

</div>

</body>
</html>

