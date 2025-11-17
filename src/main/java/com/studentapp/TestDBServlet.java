package com.studentapp; // replace with your package name

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/testdb")
public class TestDBServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver"); // load MySQL driver
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/student_course_db", 
                "root", "humera"); // change to your DB name & password
            response.getWriter().println("✅ Database connected successfully!");
            con.close();
        } catch (Exception e) {
            response.getWriter().println("❌ Error: " + e.getMessage());
        }
    }
}

