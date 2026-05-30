package com.cafe.dao;

import com.cafe.model.Offer;
import com.cafe.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class OfferDAO {

    public List<Offer> getActiveOffers() throws SQLException {
        List<Offer> offers = new ArrayList<>();
        String sql = "SELECT * FROM offers WHERE active=1 ORDER BY created_at DESC";
        try (Connection con = DBConnection.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) offers.add(mapOffer(rs));
        }
        return offers;
    }

    public List<Offer> getAllOffers() throws SQLException {
        List<Offer> offers = new ArrayList<>();
        String sql = "SELECT * FROM offers ORDER BY created_at DESC";
        try (Connection con = DBConnection.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) offers.add(mapOffer(rs));
        }
        return offers;
    }

    public boolean addOffer(Offer offer) throws SQLException {
        String sql = "INSERT INTO offers (title, description, discount_percent, image_url, valid_from, valid_to, active) VALUES (?,?,?,?,?,?,?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, offer.getTitle());
            ps.setString(2, offer.getDescription());
            ps.setInt(3, offer.getDiscountPercent());
            ps.setString(4, offer.getImageUrl());
            ps.setDate(5, offer.getValidFrom());
            ps.setDate(6, offer.getValidTo());
            ps.setBoolean(7, offer.isActive());
            return ps.executeUpdate() > 0;
        }
    }

    public boolean updateOffer(Offer offer) throws SQLException {
        String sql = "UPDATE offers SET title=?, description=?, discount_percent=?, image_url=?, valid_from=?, valid_to=?, active=? WHERE id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, offer.getTitle());
            ps.setString(2, offer.getDescription());
            ps.setInt(3, offer.getDiscountPercent());
            ps.setString(4, offer.getImageUrl());
            ps.setDate(5, offer.getValidFrom());
            ps.setDate(6, offer.getValidTo());
            ps.setBoolean(7, offer.isActive());
            ps.setInt(8, offer.getId());
            return ps.executeUpdate() > 0;
        }
    }

    public boolean deleteOffer(int id) throws SQLException {
        String sql = "DELETE FROM offers WHERE id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        }
    }

    private Offer mapOffer(ResultSet rs) throws SQLException {
        Offer o = new Offer();
        o.setId(rs.getInt("id"));
        o.setTitle(rs.getString("title"));
        o.setDescription(rs.getString("description"));
        o.setDiscountPercent(rs.getInt("discount_percent"));
        o.setImageUrl(rs.getString("image_url"));
        o.setValidFrom(rs.getDate("valid_from"));
        o.setValidTo(rs.getDate("valid_to"));
        o.setActive(rs.getBoolean("active"));
        return o;
    }
}
