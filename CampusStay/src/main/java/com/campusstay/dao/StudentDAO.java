package com.campusstay.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.campusstay.db.DBConnection;
import com.campusstay.model.Student;

public class StudentDAO {

    private static final String INSERT_STUDENT =
        "INSERT INTO students (user_id, student_name, father_name, mother_name, gender, date_of_birth, mobile_number, email, aadhaar_number, college_name, course, year_of_study, joining_date, guardian_name, guardian_mobile, permanent_address, student_photo) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

    // ==========================
    // Register Student
    // ==========================

    public boolean registerStudent(Student student) {

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(INSERT_STUDENT);

            ps.setInt(1, student.getUserId());
            ps.setString(2, student.getStudentName());
            ps.setString(3, student.getFatherName());
            ps.setString(4, student.getMotherName());
            ps.setString(5, student.getGender());
            ps.setDate(6, student.getDateOfBirth());
            ps.setString(7, student.getMobileNumber());
            ps.setString(8, student.getEmail());
            ps.setString(9, student.getAadhaarNumber());
            ps.setString(10, student.getCollegeName());
            ps.setString(11, student.getCourse());
            ps.setString(12, student.getYearOfStudy());
            ps.setDate(13, student.getJoiningDate());
            ps.setString(14, student.getGuardianName());
            ps.setString(15, student.getGuardianMobile());
            ps.setString(16, student.getPermanentAddress());
            ps.setString(17, student.getStudentPhoto());

            int rows = ps.executeUpdate();

            ps.close();
            con.close();

            return rows > 0;

        } catch (SQLException e) {

            e.printStackTrace();

            return false;

        }

    }

    // ==========================
    // Get Student ID using User ID
    // ==========================

    public int getStudentIdByUserId(int userId) {

        int studentId = 0;

        try {

            Connection con = DBConnection.getConnection();

            String sql =
                "SELECT student_id FROM students WHERE user_id=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, userId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                studentId = rs.getInt("student_id");

            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {

            e.printStackTrace();

        }

        return studentId;

    }

}
