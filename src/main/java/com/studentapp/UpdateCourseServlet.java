package com.studentapp;

import java.io.IOException;
import java.sql.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/updateCourse")
public class UpdateCourseServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        String name = request.getParameter("course_name");
        String duration = request.getParameter("duration");
        String description = request.getParameter("description");

        Connection conn = null;
        PreparedStatement ps = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/student_course_db",
                "root", "humera");

            ps = conn.prepareStatement(
                "UPDATE courses SET course_name=?, duration=?, description=? WHERE id=?");

            ps.setString(1, name);
            ps.setString(2, duration);
            ps.setString(3, description);
            ps.setInt(4, id);

            ps.executeUpdate();

            response.sendRedirect("courses.jsp");

        } catch(Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}

