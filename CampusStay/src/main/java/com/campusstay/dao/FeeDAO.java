package com.campusstay.dao;

import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.campusstay.db.DBConnection;
import com.campusstay.model.Fee;

public class FeeDAO {

    public boolean createInitialFees(int studentId, int roomId) {

        try {

            Connection con = DBConnection.getConnection();

            String roomSql = "SELECT room_type FROM rooms WHERE room_id=?";

            PreparedStatement roomPs = con.prepareStatement(roomSql);

            roomPs.setInt(1, roomId);

            ResultSet roomRs = roomPs.executeQuery();

            String roomType = null;

            if (roomRs.next()) {
                roomType = roomRs.getString("room_type");
            }

            roomRs.close();
            roomPs.close();

            if (roomType == null) {
                con.close();
                return false;
            }

            BigDecimal hostelFee;

            if (roomType.equals("Single Sharing")) {
                hostelFee = new BigDecimal("12000.00");
            } else if (roomType.equals("Two Sharing")) {
                hostelFee = new BigDecimal("10000.00");
            } else if (roomType.equals("Three Sharing")) {
                hostelFee = new BigDecimal("8000.00");
            } else if (roomType.equals("Four Sharing")) {
                hostelFee = new BigDecimal("7000.00");
            } else {
                hostelFee = new BigDecimal("0.00");
            }

            String checkSql =
                    "SELECT fee_id FROM fees WHERE student_id=?";

            PreparedStatement checkPs = con.prepareStatement(checkSql);

            checkPs.setInt(1, studentId);

            ResultSet checkRs = checkPs.executeQuery();

            if (checkRs.next()) {
                checkRs.close();
                checkPs.close();
                con.close();
                return true;
            }

            checkRs.close();
            checkPs.close();

            String insertSql =
                    "INSERT INTO fees " +
                    "(student_id, fee_type, amount, payment_method, payment_date, payment_status, transaction_id) " +
                    "VALUES (?, ?, ?, ?, ?, ?, ?)";

            PreparedStatement ps = con.prepareStatement(insertSql);

            ps.setInt(1, studentId);
            ps.setString(2, "Hostel Fee");
            ps.setBigDecimal(3, hostelFee);
            ps.setString(4, "UPI");
            ps.setDate(5, null);
            ps.setString(6, "PENDING");
            ps.setString(7, null);
            ps.executeUpdate();

            ps.setInt(1, studentId);
            ps.setString(2, "Mess Fee");
            ps.setBigDecimal(3, new BigDecimal("5000.00"));
            ps.setString(4, "UPI");
            ps.setDate(5, null);
            ps.setString(6, "PENDING");
            ps.setString(7, null);
            ps.executeUpdate();

            ps.setInt(1, studentId);
            ps.setString(2, "Security Deposit");
            ps.setBigDecimal(3, new BigDecimal("10000.00"));
            ps.setString(4, "UPI");
            ps.setDate(5, null);
            ps.setString(6, "PENDING");
            ps.setString(7, null);
            ps.executeUpdate();

            ps.close();
            con.close();

            return true;

        } catch (Exception e) {

            e.printStackTrace();

        }

        return false;
    }

    public List<Fee> getFeesByStudentId(int studentId) {

        List<Fee> fees = new ArrayList<>();

        try {

            Connection con = DBConnection.getConnection();

            String sql =
                    "SELECT * FROM fees WHERE student_id=? ORDER BY fee_id ASC";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, studentId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Fee fee = new Fee();

                fee.setFeeId(rs.getInt("fee_id"));
                fee.setStudentId(rs.getInt("student_id"));
                fee.setFeeType(rs.getString("fee_type"));
                fee.setAmount(rs.getBigDecimal("amount"));
                fee.setPaymentMethod(rs.getString("payment_method"));
                fee.setPaymentDate(rs.getDate("payment_date"));
                fee.setPaymentStatus(rs.getString("payment_status"));
                fee.setTransactionId(rs.getString("transaction_id"));
                fee.setCreatedAt(rs.getTimestamp("created_at"));

                fees.add(fee);
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {

            e.printStackTrace();

        }

        return fees;
    }
}
