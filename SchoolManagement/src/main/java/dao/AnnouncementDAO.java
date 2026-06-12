package dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.Announcement;

// By extending userdao, this class automatically inherits the working getConnection() method
public class AnnouncementDAO extends userdao {

    // Fetch all announcements ordered by newest first
    public List<Announcement> getAllAnnouncements() {
        List<Announcement> list = new ArrayList<>();
        String query = "SELECT * FROM announcements ORDER BY created_at DESC";
        
        // Using super.getConnection() to use the connection credentials from userdao
        try (Connection con = super.getConnection();
             PreparedStatement ps = con.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                Announcement ann = new Announcement();
                ann.setId(rs.getInt("id"));
                ann.setTitle(rs.getString("title"));
                ann.setMessage(rs.getString("message"));
                ann.setClass_name(rs.getString("class_name"));
                ann.setCreated_at(rs.getTimestamp("created_at"));
                list.add(ann);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // Insert a new announcement
    public boolean addAnnouncement(Announcement ann) {
        boolean rowInserted = false;
        String query = "INSERT INTO announcements (title, message, class_name) VALUES (?, ?, ?)";
        
        try (Connection con = super.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {
            
            ps.setString(1, ann.getTitle());
            ps.setString(2, ann.getMessage());
            ps.setString(3, ann.getClass_name());
            
            rowInserted = ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return rowInserted;
    }

    // Delete an announcement by ID
    public boolean deleteAnnouncement(int id) {
        boolean rowDeleted = false;
        String query = "DELETE FROM announcements WHERE id = ?";
        
        try (Connection con = super.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {
            
            ps.setInt(1, id);
            rowDeleted = ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return rowDeleted;
    }
}