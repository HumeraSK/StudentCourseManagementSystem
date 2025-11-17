package com.studentapp;

import java.io.IOException;
import java.sql.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/deleteStudent")
public class DeleteStudentServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection conn = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/student_course_db", "root", "humera");

            PreparedStatement ps = conn.prepareStatement("DELETE FROM students WHERE id=?");
            ps.setInt(1, id);

            int rows = ps.executeUpdate();

            if (rows > 0) {
                response.sendRedirect("students.jsp?success=Student deleted successfully!");
            } else {
                response.sendRedirect("students.jsp?error=Student not found!");
            }

            conn.close();

        } catch (Exception e) {
            response.sendRedirect("students.jsp?error=" + e.getMessage());
        }
    }
}

