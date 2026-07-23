package com.campusstay.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.campusstay.db.DBConnection;
import com.campusstay.model.Student;

public class StudentProfileDAO {

    public Student getStudentProfile(int userId) {

        Student student = null;

        try {

            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM students WHERE user_id=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, userId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                student = new Student();

                student.setStudentId(rs.getInt("student_id"));
                student.setUserId(rs.getInt("user_id"));
                student.setStudentName(rs.getString("student_name"));
                student.setFatherName(rs.getString("father_name"));
                student.setMotherName(rs.getString("mother_name"));
                student.setGender(rs.getString("gender"));
                student.setDateOfBirth(rs.getDate("date_of_birth"));
                student.setMobileNumber(rs.getString("mobile_number"));
                student.setEmail(rs.getString("email"));
                student.setAadhaarNumber(rs.getString("aadhaar_number"));
                student.setCollegeName(rs.getString("college_name"));
                student.setCourse(rs.getString("course"));
                student.setYearOfStudy(rs.getString("year_of_study"));
                student.setJoiningDate(rs.getDate("joining_date"));
                student.setGuardianName(rs.getString("guardian_name"));
                student.setGuardianMobile(rs.getString("guardian_mobile"));
                student.setPermanentAddress(rs.getString("permanent_address"));
                student.setStudentPhoto(rs.getString("student_photo"));
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return student;
    }
}
