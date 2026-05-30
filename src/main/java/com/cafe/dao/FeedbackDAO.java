package com.cafe.dao;

import com.cafe.model.Feedback;
import com.cafe.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class FeedbackDAO {

    public boolean addFeedback(Feedback fb) throws SQLException {
        String sql = "INSERT INTO feedback (user_id, menu_item_id, rating, comment) VALUES (?,?,?,?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, fb.getUserId());
            ps.setInt(2, fb.getMenuItemId());
            ps.setInt(3, fb.getRating());
            ps.setString(4, fb.getComment());
            return ps.executeUpdate() > 0;
        }
    }

    public List<Feedback> getFeedbackByUser(int userId) throws SQLException {
        List<Feedback> list = new ArrayList<>();
        String sql = "SELECT f.*, u.name as user_name, m.name as item_name FROM feedback f " +
                     "JOIN users u ON f.user_id=u.id LEFT JOIN menu_items m ON f.menu_item_id=m.id " +
                     "WHERE f.user_id=? ORDER BY f.created_at DESC";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapFeedback(rs));
        }
        return list;
    }

    public List<Feedback> getAllFeedback() throws SQLException {
        List<Feedback> list = new ArrayList<>();
        String sql = "SELECT f.*, u.name as user_name, m.name as item_name FROM feedback f " +
                     "JOIN users u ON f.user_id=u.id LEFT JOIN menu_items m ON f.menu_item_id=m.id " +
                     "ORDER BY f.created_at DESC";
        try (Connection con = DBConnection.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) list.add(mapFeedback(rs));
        }
        return list;
    }

    private Feedback mapFeedback(ResultSet rs) throws SQLException {
        Feedback f = new Feedback();
        f.setId(rs.getInt("id"));
        f.setUserId(rs.getInt("user_id"));
        f.setMenuItemId(rs.getInt("menu_item_id"));
        f.setRating(rs.getInt("rating"));
        f.setComment(rs.getString("comment"));
        f.setUserName(rs.getString("user_name"));
        f.setItemName(rs.getString("item_name"));
        f.setCreatedAt(rs.getTimestamp("created_at"));
        return f;
    }
}
