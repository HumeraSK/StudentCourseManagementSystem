package com.studentapp;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/deleteCourse")
public class DeleteCourseServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/student_course_db",
                "root", "humera"
            );

            PreparedStatement ps = con.prepareStatement("DELETE FROM courses WHERE id = ?");
            ps.setInt(1, id);
            ps.executeUpdate();

            con.close();

            response.sendRedirect("courses.jsp?success=deleted");

        } catch (Exception e) {
            response.sendRedirect("courses.jsp?error=" + e.getMessage());
        }
    }
}

