package com.campusstay.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.campusstay.db.DBConnection;
import com.campusstay.model.Notice;

public class NoticeDAO {

    public List<Notice> getAllNotices() {

        List<Notice> notices = new ArrayList<>();

        String sql =
                "SELECT * FROM notices " +
                "ORDER BY notice_date DESC, notice_id DESC";

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Notice notice = new Notice();

                notice.setNoticeId(rs.getInt("notice_id"));
                notice.setNoticeTitle(rs.getString("notice_title"));
                notice.setNoticeDescription(rs.getString("notice_description"));
                notice.setNoticeDate(rs.getDate("notice_date"));
                notice.setCreatedBy(rs.getInt("created_by"));
                notice.setCreatedAt(rs.getTimestamp("created_at"));

                notices.add(notice);
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {

            e.printStackTrace();

        }

        return notices;
    }
}
