package com.demo.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.demo.model.User;

public class UserDAO {

    private Connection connection;

    public UserDAO() {
        connection = DBConnection.getConnection();
    }

    // Register User
    public boolean registerUser(User user) {

        boolean status = false;

        try {

            String sql = "INSERT INTO users(name,email,mobile,password,role,status) VALUES(?,?,?,?,?,?)";

            PreparedStatement ps = connection.prepareStatement(sql);

            ps.setString(1, user.getName());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getMobile());
            ps.setString(4, user.getPassword());
            ps.setString(5, user.getRole());
            ps.setString(6, user.getStatus());

            int rows = ps.executeUpdate();

            if (rows > 0) {
                status = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    // Login User
    public User loginUser(String email, String password) {

        User user = null;

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement ps = connection.prepareStatement(
                     "SELECT * FROM users WHERE email=? AND password=?")) {

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                user = new User();
                user.setId(rs.getInt("id"));
                user.setName(rs.getString("name"));
                user.setEmail(rs.getString("email"));
                user.setMobile(rs.getString("mobile"));
                user.setPassword(rs.getString("password"));
                user.setRole(rs.getString("role"));
                user.setStatus(rs.getString("status"));
                user.setCreatedDate(rs.getTimestamp("created_date"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return user;
    }
    // Get All Users
    public List<User> getAllUsers() {

        List<User> list = new ArrayList<>();

        try {

            String sql = "SELECT * FROM users";

            PreparedStatement ps = connection.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                User user = new User();

                user.setId(rs.getInt("id"));
                user.setName(rs.getString("name"));
                user.setEmail(rs.getString("email"));
                user.setMobile(rs.getString("mobile"));
                user.setRole(rs.getString("role"));
                user.setStatus(rs.getString("status"));
                user.setCreatedDate(rs.getTimestamp("created_date"));

                list.add(user);

            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // Get User By ID
    public User getUserById(int id) {

        User user = null;

        try {

            String sql = "SELECT * FROM users WHERE id=?";

            PreparedStatement ps = connection.prepareStatement(sql);

            ps.setInt(1, id);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                user = new User();

                user.setId(rs.getInt("id"));
                user.setName(rs.getString("name"));
                user.setEmail(rs.getString("email"));
                user.setMobile(rs.getString("mobile"));
                user.setPassword(rs.getString("password"));
                user.setRole(rs.getString("role"));
                user.setStatus(rs.getString("status"));
                user.setCreatedDate(rs.getTimestamp("created_date"));

            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return user;
    }

    // Update User
    public boolean updateUser(User user) {

        boolean status = false;

        try {

            String sql = "UPDATE users SET name=?, email=?, mobile=?, role=?, status=? WHERE id=?";

            PreparedStatement ps = connection.prepareStatement(sql);

            ps.setString(1, user.getName());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getMobile());
            ps.setString(4, user.getRole());
            ps.setString(5, user.getStatus());
            ps.setInt(6, user.getId());

            int rows = ps.executeUpdate();

            if (rows > 0) {
                status = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    // Delete User
    public boolean deleteUser(int id) {

        boolean status = false;

        try {

            String sql = "DELETE FROM users WHERE id=?";

            PreparedStatement ps = connection.prepareStatement(sql);

            ps.setInt(1, id);

            int rows = ps.executeUpdate();

            if (rows > 0) {
                status = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    // Change Password
    public boolean changePassword(int id, String password) {

        boolean status = false;

        try {

            String sql = "UPDATE users SET password=? WHERE id=?";

            PreparedStatement ps = connection.prepareStatement(sql);

            ps.setString(1, password);
            ps.setInt(2, id);

            int rows = ps.executeUpdate();

            if (rows > 0) {
                status = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }
        // ADD THIS METHOD HERE
        public int getTotalUsers() {

            int count = 0;

            String sql = "SELECT COUNT(*) FROM users";

            try (
                Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql);
                ResultSet rs = ps.executeQuery()
            ) {

                if (rs.next()) {
                    count = rs.getInt(1);
                }

            } catch (Exception e) {
                e.printStackTrace();
            }

            return count;
        }

    }
