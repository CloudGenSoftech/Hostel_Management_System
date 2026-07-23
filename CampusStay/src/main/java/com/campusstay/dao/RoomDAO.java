package com.campusstay.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.campusstay.db.DBConnection;
import com.campusstay.model.Room;

public class RoomDAO {

    public List<Room> getAvailableRooms() {

        List<Room> rooms = new ArrayList<>();

        try {

            Connection con = DBConnection.getConnection();

            String sql =
            "SELECT * FROM rooms WHERE available_beds > 0 AND room_status='AVAILABLE'";

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            while(rs.next()){

                Room room = new Room();

                room.setRoomId(rs.getInt("room_id"));
                room.setRoomNumber(rs.getString("room_number"));
                room.setRoomType(rs.getString("room_type"));
                room.setTotalBeds(rs.getInt("total_beds"));
                room.setAvailableBeds(rs.getInt("available_beds"));
                room.setRoomStatus(rs.getString("room_status"));

                rooms.add(room);

            }

            rs.close();
            ps.close();
            con.close();

        }catch(Exception e){

            e.printStackTrace();

        }

        return rooms;

    }

}
