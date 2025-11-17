package com.studentapp;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    private static final String URL = "jdbc:mysql://boakeuguqmmnwwx3wwkm-mysql.services.clever-cloud.com:3306/boakeuguqmmnwwx3wwkm";
    private static final String USER = "u17gog7q7wzjkz4j";
    private static final String PASSWORD = "humerahumera"; // Replace with your Clever Cloud DB password

    public static Connection getConnection() {
        Connection con = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(URL, USER, PASSWORD);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return con;
    }
}
