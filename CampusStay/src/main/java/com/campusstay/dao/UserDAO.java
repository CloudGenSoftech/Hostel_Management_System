package com.campusstay.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

import com.campusstay.db.DBConnection;
import com.campusstay.model.User;

public class UserDAO {

    private static final String INSERT_USER =
            "INSERT INTO users (username, password, full_name, email, mobile_number, role, account_status) VALUES (?, ?, ?, ?, ?, ?, ?)";

    public int registerUser(User user) {

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                    INSERT_USER,
                    Statement.RETURN_GENERATED_KEYS);

            ps.setString(1, user.getUsername());
            ps.setString(2, user.getPassword());
            ps.setString(3, user.getFullName());
            ps.setString(4, user.getEmail());
            ps.setString(5, user.getMobileNumber());
            ps.setString(6, user.getRole());
            ps.setString(7, user.getAccountStatus());

            int rows = ps.executeUpdate();

            if (rows > 0) {

                ResultSet rs = ps.getGeneratedKeys();

                if (rs.next()) {

                    int userId = rs.getInt(1);

                    rs.close();
                    ps.close();
                    con.close();

                    return userId;
                }

            }

            ps.close();
            con.close();

        } catch (SQLException e) {

            e.printStackTrace();

        }

        return 0;

    }

}
