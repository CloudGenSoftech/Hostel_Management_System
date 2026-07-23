package com.campusstay.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.campusstay.db.DBConnection;
import com.campusstay.model.Complaint;

public class ComplaintDAO {

    public boolean registerComplaint(Complaint complaint) {

        String sql =
                "INSERT INTO complaints " +
                "(student_id, complaint_title, complaint_description, complaint_category, image_path, complaint_status) " +
                "VALUES (?, ?, ?, ?, ?, ?)";

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, complaint.getStudentId());
            ps.setString(2, complaint.getComplaintTitle());
            ps.setString(3, complaint.getComplaintDescription());
            ps.setString(4, complaint.getComplaintCategory());
            ps.setString(5, complaint.getImagePath());
            ps.setString(6, "PENDING");

            int rows = ps.executeUpdate();

            ps.close();
            con.close();

            return rows > 0;

        } catch (Exception e) {

            e.printStackTrace();

        }

        return false;
    }

    public List<Complaint> getComplaintsByStudentId(int studentId) {

        List<Complaint> complaints = new ArrayList<>();

        String sql =
                "SELECT * FROM complaints " +
                "WHERE student_id=? " +
                "ORDER BY complaint_id DESC";

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, studentId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Complaint complaint = new Complaint();

                complaint.setComplaintId(rs.getInt("complaint_id"));
                complaint.setStudentId(rs.getInt("student_id"));
                complaint.setComplaintTitle(rs.getString("complaint_title"));
                complaint.setComplaintDescription(rs.getString("complaint_description"));
                complaint.setComplaintCategory(rs.getString("complaint_category"));
                complaint.setImagePath(rs.getString("image_path"));
                complaint.setComplaintStatus(rs.getString("complaint_status"));
                complaint.setCreatedAt(rs.getTimestamp("created_at"));
                complaint.setResolvedAt(rs.getTimestamp("resolved_at"));

                complaints.add(complaint);
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {

            e.printStackTrace();

        }

        return complaints;
    }
}
