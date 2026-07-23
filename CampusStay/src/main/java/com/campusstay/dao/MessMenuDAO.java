package com.campusstay.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.campusstay.db.DBConnection;
import com.campusstay.model.MessMenu;

public class MessMenuDAO {

    public List<MessMenu> getWeeklyMenu() {

        List<MessMenu> menuList = new ArrayList<>();

        String sql =
                "SELECT * FROM mess_menu " +
                "ORDER BY FIELD(day_of_week, " +
                "'Monday', 'Tuesday', 'Wednesday', 'Thursday', " +
                "'Friday', 'Saturday', 'Sunday')";

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                MessMenu menu = new MessMenu();

                menu.setMenuId(rs.getInt("menu_id"));
                menu.setDayOfWeek(rs.getString("day_of_week"));
                menu.setBreakfast(rs.getString("breakfast"));
                menu.setLunch(rs.getString("lunch"));
                menu.setSnacks(rs.getString("snacks"));
                menu.setDinner(rs.getString("dinner"));
                menu.setUpdatedBy(rs.getInt("updated_by"));
                menu.setUpdatedAt(rs.getTimestamp("updated_at"));

                menuList.add(menu);
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {

            e.printStackTrace();

        }

        return menuList;
    }
}
