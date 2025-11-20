package dao;

import java.sql.*;
import model.User;
import util.DBUtil; // assuming your DBUtil class is in util package

public class UserDAO {

    private Connection conn;

    public UserDAO() {
        try {
            conn = DBUtil.getConnection(); // reuse your DBUtil
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // Register a new user
    public boolean register(User user) {
        // Check if email already exists
        if(getUserByEmail(user.getEmail()) != null) {
            return false; // email already exists
        }

        String sql = "INSERT INTO users(fullname, email, password) VALUES (?, ?, ?)";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, user.getFullname());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getPassword()); // TODO: hash password in production
            int rows = ps.executeUpdate();
            return rows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // Login user
    public User login(String email, String password) {
        String sql = "SELECT * FROM users WHERE email=? AND password=?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, email);
            ps.setString(2, password); // TODO: hash password in production
            ResultSet rs = ps.executeQuery();
            if(rs.next()) {
                User user = new User();
                user.setId(rs.getInt("id"));
                user.setFullname(rs.getString("fullname"));
                user.setEmail(rs.getString("email"));
                user.setPassword(rs.getString("password"));
                return user;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    // Helper: get user by email
    public User getUserByEmail(String email) {
        String sql = "SELECT * FROM users WHERE email=?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();
            if(rs.next()) {
                User user = new User();
                user.setId(rs.getInt("id"));
                user.setFullname(rs.getString("fullname"));
                user.setEmail(rs.getString("email"));
                user.setPassword(rs.getString("password"));
                return user;
            }
        } catch(SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    public boolean updateUser(User user){
        String sql = "UPDATE users SET name=?, email=?, password=? WHERE id=?";
        try(Connection conn = DBUtil.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, user.getFullname());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getPassword());
            ps.setInt(4, user.getId());
            return ps.executeUpdate() > 0;
        } catch(Exception e){
            e.printStackTrace();
            return false;
        }
    }

}
