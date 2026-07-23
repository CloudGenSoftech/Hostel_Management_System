package com.campusstay.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.campusstay.db.DBConnection;
import com.campusstay.model.EmergencyContact;

public class EmergencyContactDAO {

    public List<EmergencyContact> getAllEmergencyContacts() {

        List<EmergencyContact> contacts = new ArrayList<>();

        String sql =
                "SELECT * FROM emergency_contacts " +
                "ORDER BY contact_id ASC";

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                EmergencyContact contact = new EmergencyContact();

                contact.setContactId(rs.getInt("contact_id"));
                contact.setContactName(rs.getString("contact_name"));
                contact.setDesignation(rs.getString("designation"));
                contact.setPhoneNumber(rs.getString("phone_number"));
                contact.setEmail(rs.getString("email"));
                contact.setAvailability(rs.getString("availability"));
                contact.setCreatedAt(rs.getTimestamp("created_at"));

                contacts.add(contact);
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {

            e.printStackTrace();

        }

        return contacts;
    }
}
