package com.campusstay.db;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    private static final String URL =
            "jdbc:mysql://192.168.106.160:3306/campusstay";

    private static final String USERNAME = "campususer";

    private static final String PASSWORD = "Campus@123";

    public static Connection getConnection() {

        try {

            // Load MySQL JDBC Driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(URL, USERNAME, PASSWORD);

            System.out.println("Database Connected Successfully!");

            return con;

        } catch (ClassNotFoundException e) {

            throw new RuntimeException("MySQL JDBC Driver Not Found!", e);

        } catch (SQLException e) {

            throw new RuntimeException("Database Connection Failed!", e);

        }

    }

}
