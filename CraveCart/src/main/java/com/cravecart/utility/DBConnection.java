package com.cravecart.utility;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    private static final String URL =
        "jdbc:mysql://localhost:3306/cravecart";

    private static final String USER =
        System.getenv("CRAVECART_DB_USER");

    private static final String PASSWORD =
        System.getenv("CRAVECART_DB_PASSWORD");

    public static Connection getConnection() {

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            return DriverManager.getConnection(
                URL, USER, PASSWORD
            );

        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
}