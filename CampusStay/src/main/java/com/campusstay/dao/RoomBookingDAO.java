package com.campusstay.dao;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.campusstay.db.DBConnection;
import com.campusstay.model.RoomBooking;

public class RoomBookingDAO {

    public boolean hasActiveBooking(int studentId) {

        String sql =
                "SELECT booking_id FROM room_booking " +
                "WHERE student_id=? AND booking_status='ACTIVE'";

        try (
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)
        ) {

            ps.setInt(1, studentId);

            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    public boolean bookRoom(int studentId, int roomId) {

        Connection con = null;

        try {

            con = DBConnection.getConnection();
            con.setAutoCommit(false);

            String checkBookingSql =
                    "SELECT booking_id FROM room_booking " +
                    "WHERE student_id=? AND booking_status='ACTIVE'";

            try (PreparedStatement checkPs =
                         con.prepareStatement(checkBookingSql)) {

                checkPs.setInt(1, studentId);

                try (ResultSet rs = checkPs.executeQuery()) {

                    if (rs.next()) {
                        con.rollback();
                        return false;
                    }
                }
            }

            String updateRoomSql =
                    "UPDATE rooms " +
                    "SET available_beds=available_beds-1 " +
                    "WHERE room_id=? " +
                    "AND available_beds>0 " +
                    "AND room_status='AVAILABLE'";

            int updatedRooms;

            try (PreparedStatement updatePs =
                         con.prepareStatement(updateRoomSql)) {

                updatePs.setInt(1, roomId);
                updatedRooms = updatePs.executeUpdate();
            }

            if (updatedRooms == 0) {
                con.rollback();
                return false;
            }

            String bookingSql =
                    "INSERT INTO room_booking " +
                    "(student_id, room_id, booking_date, booking_status) " +
                    "VALUES (?, ?, ?, ?)";

            int insertedRows;

            try (PreparedStatement bookingPs =
                         con.prepareStatement(bookingSql)) {

                bookingPs.setInt(1, studentId);
                bookingPs.setInt(2, roomId);
                bookingPs.setDate(
                        3,
                        new Date(System.currentTimeMillis())
                );
                bookingPs.setString(4, "ACTIVE");

                insertedRows = bookingPs.executeUpdate();
            }

            if (insertedRows > 0) {
                con.commit();
                return true;
            }

            con.rollback();

        } catch (Exception e) {

            e.printStackTrace();

            if (con != null) {
                try {
                    con.rollback();
                } catch (Exception rollbackException) {
                    rollbackException.printStackTrace();
                }
            }

        } finally {

            if (con != null) {
                try {
                    con.setAutoCommit(true);
                    con.close();
                } catch (Exception closeException) {
                    closeException.printStackTrace();
                }
            }
        }

        return false;
    }

    public RoomBooking getActiveBooking(int studentId) {

        String sql =
                "SELECT rb.booking_id, rb.student_id, rb.room_id, " +
                "rb.booking_date, rb.booking_status, " +
                "r.room_number, r.room_type " +
                "FROM room_booking rb " +
                "INNER JOIN rooms r ON rb.room_id=r.room_id " +
                "WHERE rb.student_id=? " +
                "AND rb.booking_status='ACTIVE' " +
                "ORDER BY rb.booking_id DESC LIMIT 1";

        try (
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)
        ) {

            ps.setInt(1, studentId);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    RoomBooking booking = new RoomBooking();

                    booking.setBookingId(
                            rs.getInt("booking_id")
                    );

                    booking.setStudentId(
                            rs.getInt("student_id")
                    );

                    booking.setRoomId(
                            rs.getInt("room_id")
                    );

                    booking.setBookingDate(
                            rs.getDate("booking_date")
                    );

                    booking.setBookingStatus(
                            rs.getString("booking_status")
                    );

                    booking.setRoomNumber(
                            rs.getString("room_number")
                    );

                    booking.setRoomType(
                            rs.getString("room_type")
                    );

                    return booking;
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return null;
    }
}
