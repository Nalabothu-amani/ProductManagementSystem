package com.pms.dao;

import com.pms.model.User;
import com.pms.util.DBConnection;
import com.pms.util.PasswordUtil;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

public class UserDAO {

    private User map(ResultSet rs) throws SQLException {
        User u = new User();
        u.setId(rs.getInt("id"));
        u.setFullName(rs.getString("full_name"));
        u.setEmail(rs.getString("email"));
        u.setRole(rs.getString("role"));
        u.setStatus(rs.getString("status"));
        u.setStatusMessage(rs.getString("status_message"));
        u.setCreatedAt(rs.getTimestamp("created_at"));
        return u;
    }

    /** Returns the user when email + password match (any status), otherwise null. */
    public User authenticate(String email, String password) throws SQLException {
        String sql = "SELECT * FROM users WHERE email = ? AND password_hash = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, email);
            ps.setString(2, PasswordUtil.sha256(password));
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? map(rs) : null;
            }
        }
    }

    public User findById(int id) throws SQLException {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement("SELECT * FROM users WHERE id = ?")) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? map(rs) : null;
            }
        }
    }

    public boolean emailExists(String email) throws SQLException {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement("SELECT 1 FROM users WHERE email = ?")) {
            ps.setString(1, email);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        }
    }

    /** New registrations start as PENDING until the admin approves them. */

/** New registrations are automatically activated. */
public void register(String fullName, String email, String password) throws SQLException {
    String sql = "INSERT INTO users "
            + "(full_name, email, password_hash, role, status) "
            + "VALUES (?, ?, ?, 'USER', 'ACTIVE')";
    try (Connection con = DBConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(sql)) {
        ps.setString(1, fullName);
        ps.setString(2, email);
        ps.setString(3, PasswordUtil.sha256(password));
        ps.executeUpdate();
    }
}


    /** All normal users (not admins), pending ones first, with their product count. */
    public List<User> findAllUsers() throws SQLException {
        String sql = "SELECT u.*, (SELECT COUNT(*) FROM products p WHERE p.created_by = u.id) AS product_count "
                + "FROM users u WHERE u.role = 'USER' "
                + "ORDER BY FIELD(u.status,'PENDING','ACTIVE','BLOCKED'), u.created_at DESC";
        List<User> list = new ArrayList<>();
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                User u = map(rs);
                u.setProductCount(rs.getInt("product_count"));
                list.add(u);
            }
        }
        return list;
    }

    public List<User> findByStatus(String status, int limit) throws SQLException {
        String sql = "SELECT * FROM users WHERE role = 'USER' AND status = ? ORDER BY created_at DESC LIMIT ?";
        List<User> list = new ArrayList<>();
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, limit);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(map(rs));
            }
        }
        return list;
    }

    /** Admin sets a user's status (and an optional message the user will see). */
    public void updateStatus(int id, String status, String message) throws SQLException {
        String sql = "UPDATE users SET status = ?, status_message = ? WHERE id = ? AND role = 'USER'";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, status);
            if (message == null || message.isEmpty()) ps.setNull(2, java.sql.Types.VARCHAR);
            else ps.setString(2, message);
            ps.setInt(3, id);
            ps.executeUpdate();
        }
    }

    public void deleteUser(int id) throws SQLException {
        try (Connection con = DBConnection.getConnection()) {
            try (PreparedStatement ps = con.prepareStatement("UPDATE products SET created_by = NULL WHERE created_by = ?")) {
                ps.setInt(1, id);
                ps.executeUpdate();
            }
            try (PreparedStatement ps = con.prepareStatement("DELETE FROM users WHERE id = ? AND role = 'USER'")) {
                ps.setInt(1, id);
                ps.executeUpdate();
            }
        }
    }

    /** Keys: total, pending, active, blocked. */
    public Map<String, Integer> userStats() throws SQLException {
        String sql = "SELECT COUNT(*) AS total, "
                + "COALESCE(SUM(status='PENDING'),0) AS pending, "
                + "COALESCE(SUM(status='ACTIVE'),0) AS active, "
                + "COALESCE(SUM(status='BLOCKED'),0) AS blocked FROM users WHERE role = 'USER'";
        Map<String, Integer> m = new LinkedHashMap<>();
        m.put("total", 0); m.put("pending", 0); m.put("active", 0); m.put("blocked", 0);
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                m.put("total", rs.getInt("total"));
                m.put("pending", rs.getInt("pending"));
                m.put("active", rs.getInt("active"));
                m.put("blocked", rs.getInt("blocked"));
            }
        }
        return m;
    }
}
