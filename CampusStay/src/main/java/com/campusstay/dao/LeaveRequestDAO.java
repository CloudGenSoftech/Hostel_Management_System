package com.campusstay.dao;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.campusstay.db.DBConnection;
import com.campusstay.model.LeaveRequest;

public class LeaveRequestDAO {

    public boolean submitLeaveRequest(LeaveRequest leaveRequest) {

        String sql =
                "INSERT INTO leave_requests " +
                "(student_id, leave_from, leave_to, reason, destination, guardian_mobile, request_date, approval_status) " +
                "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, leaveRequest.getStudentId());
            ps.setDate(2, leaveRequest.getLeaveFrom());
            ps.setDate(3, leaveRequest.getLeaveTo());
            ps.setString(4, leaveRequest.getReason());
            ps.setString(5, leaveRequest.getDestination());
            ps.setString(6, leaveRequest.getGuardianMobile());
            ps.setDate(7, new Date(System.currentTimeMillis()));
            ps.setString(8, "PENDING");

            int rows = ps.executeUpdate();

            ps.close();
            con.close();

            return rows > 0;

        } catch (Exception e) {

            e.printStackTrace();

        }

        return false;
    }

    public List<LeaveRequest> getLeaveRequestsByStudentId(int studentId) {

        List<LeaveRequest> leaveRequests = new ArrayList<>();

        String sql =
                "SELECT * FROM leave_requests " +
                "WHERE student_id=? " +
                "ORDER BY leave_id DESC";

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, studentId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                LeaveRequest leaveRequest = new LeaveRequest();

                leaveRequest.setLeaveId(rs.getInt("leave_id"));
                leaveRequest.setStudentId(rs.getInt("student_id"));
                leaveRequest.setLeaveFrom(rs.getDate("leave_from"));
                leaveRequest.setLeaveTo(rs.getDate("leave_to"));
                leaveRequest.setReason(rs.getString("reason"));
                leaveRequest.setDestination(rs.getString("destination"));
                leaveRequest.setGuardianMobile(rs.getString("guardian_mobile"));
                leaveRequest.setRequestDate(rs.getDate("request_date"));
                leaveRequest.setApprovalStatus(rs.getString("approval_status"));
                leaveRequest.setApprovedBy(rs.getInt("approved_by"));
                leaveRequest.setCreatedAt(rs.getTimestamp("created_at"));

                leaveRequests.add(leaveRequest);
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {

            e.printStackTrace();

        }

        return leaveRequests;
    }
}
