package dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import model.User;

public class userdao {

    String url = "jdbc:mysql://localhost:3306/school_Db";
    String user = "root";
    String pass = "Saaho";
    String sql;

    // 1. Create connection
    protected Connection getConnection() {
        Connection con = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(url, user, pass);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return con;
    }

    
    // 2. Registration logic (UPDATED with 7 fields)
    public boolean registerUser(User user) throws Exception {
        sql = "insert into students (name, email, pass, role, phone, dob, address) values (?,?,?,?,?,?,?)";
        try (Connection con = getConnection(); PreparedStatement pst = con.prepareStatement(sql)) {
            pst.setString(1, user.getName());
            pst.setString(2, user.getEmail());
            pst.setString(3, user.getPassword());
            pst.setString(4, user.getRole());
            pst.setLong(5, user.getPhone());
            pst.setString(6, user.getDob());
            pst.setString(7, user.getAddress());
            return pst.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // 3. Login logic
    public String loginUser(String email, String pass) throws Exception {
        sql = "select role from students where email = ? and pass = ?";
        try (Connection con = getConnection(); PreparedStatement pst = con.prepareStatement(sql)) {
            pst.setString(1, email);
            pst.setString(2, pass);
            try (ResultSet r = pst.executeQuery()) {
                if (r.next()) {
                    return r.getString("role");
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    // 4. Fetch all users (UPDATED to use the comprehensive constructor format)
    public List<User> getAllUser() throws Exception {
        List<User> l = new ArrayList<>();
        sql = "Select * from students";
        try (Connection con = getConnection();
                PreparedStatement pst = con.prepareStatement(sql);
                ResultSet r = pst.executeQuery()) {
            while (r.next()) {
                l.add(new User(
                    r.getString("name"), 
                    r.getString("email"), 
                    r.getString("pass"), 
                    r.getString("role"),
                    r.getLong("phone"),
                    r.getString("dob"),
                    r.getString("address")
                ));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return l;
    }

    // 5. Delete user by email
    public boolean deleteUser(String email) throws Exception {
        sql = "delete from students where email = ?";
        try (Connection con = getConnection(); PreparedStatement pst = con.prepareStatement(sql)) {
            pst.setString(1, email);
            return pst.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

 // Replace the old updateUser method inside userdao.java with this version
    public boolean updateUser(User user) throws Exception {
        sql = "UPDATE students SET name=?, pass=?, role=?, phone=?, dob=?, address=? WHERE email=?";
        try (Connection con = getConnection(); PreparedStatement pst = con.prepareStatement(sql)) {
            pst.setString(1, user.getName());
            pst.setString(2, user.getPassword());
            pst.setString(3, user.getRole());
            pst.setLong(4, user.getPhone());
            pst.setString(5, user.getDob());
            pst.setString(6, user.getAddress());
            pst.setString(7, user.getEmail());
            
            return pst.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // Update full professional profile metrics
    public boolean updateFullProfile(String email, String phone, String dob, String address, String fileName) {
        String sql = "UPDATE students SET phone=?, dob=?, address=? WHERE email=?";

        try (Connection con = getConnection(); PreparedStatement pst = con.prepareStatement(sql)) {
            pst.setString(1, phone);
            pst.setString(2, dob);
            pst.setString(3, address);
            pst.setString(4, email);

            return pst.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // Fetch single user data
    public User getUserByEmail(String email) {
        User user = null;
        String sql = "SELECT * FROM students WHERE email = ?";
        try (Connection con = getConnection(); PreparedStatement pst = con.prepareStatement(sql)) {

            pst.setString(1, email);
            try (ResultSet rs = pst.executeQuery()) {
                if (rs.next()) {
                    user = new User();
                    user.setName(rs.getString("name"));
                    user.setEmail(rs.getString("email"));
                    user.setRole(rs.getString("role"));
                    user.setPhone(rs.getLong("phone"));
                    user.setDob(rs.getString("dob"));
                    user.setAddress(rs.getString("address"));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return user;
    }
}