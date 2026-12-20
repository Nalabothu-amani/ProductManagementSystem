package com.pms.dao;

import com.pms.model.Product;
import com.pms.util.DBConnection;

import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Types;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

public class ProductDAO {

    /** Products with quantity <= this value are shown as "Low stock". */
    public static final int LOW_STOCK_LIMIT = 10;

    private static final String BASE =
            "SELECT p.*, u.full_name AS owner_name FROM products p LEFT JOIN users u ON u.id = p.created_by";

    private Product map(ResultSet rs) throws SQLException {
        Product p = new Product();
        p.setId(rs.getInt("id"));
        p.setName(rs.getString("name"));
        p.setCategory(rs.getString("category"));
        p.setPrice(rs.getBigDecimal("price"));
        p.setQuantity(rs.getInt("quantity"));
        p.setDescription(rs.getString("description"));
        p.setCreatedAt(rs.getTimestamp("created_at"));
        int owner = rs.getInt("created_by");
        p.setCreatedBy(rs.wasNull() ? null : Integer.valueOf(owner));
        p.setOwnerName(rs.getString("owner_name"));
        return p;
    }

    private List<Product> query(String sql, Object... params) throws SQLException {
        List<Product> list = new ArrayList<>();
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            for (int i = 0; i < params.length; i++) ps.setObject(i + 1, params[i]);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(map(rs));
            }
        }
        return list;
    }

    public List<Product> findAll(String keyword, String category) throws SQLException {
        StringBuilder sql = new StringBuilder(BASE + " WHERE 1=1");
        List<Object> params = new ArrayList<>();
        if (keyword != null && !keyword.trim().isEmpty()) {
            sql.append(" AND (p.name LIKE ? OR p.description LIKE ?)");
            String k = "%" + keyword.trim() + "%";
            params.add(k);
            params.add(k);
        }
        if (category != null && !category.trim().isEmpty()) {
            sql.append(" AND p.category = ?");
            params.add(category.trim());
        }
        sql.append(" ORDER BY p.id DESC");
        return query(sql.toString(), params.toArray());
    }

    public Product findById(int id) throws SQLException {
        List<Product> list = query(BASE + " WHERE p.id = ?", id);
        return list.isEmpty() ? null : list.get(0);
    }

    public void insert(Product p) throws SQLException {
        String sql = "INSERT INTO products (name, category, price, quantity, description, created_by) VALUES (?,?,?,?,?,?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, p.getName());
            ps.setString(2, p.getCategory());
            ps.setBigDecimal(3, p.getPrice());
            ps.setInt(4, p.getQuantity());
            ps.setString(5, p.getDescription());
            if (p.getCreatedBy() == null) ps.setNull(6, Types.INTEGER);
            else ps.setInt(6, p.getCreatedBy());
            ps.executeUpdate();
        }
    }

    public void update(Product p) throws SQLException {
        String sql = "UPDATE products SET name=?, category=?, price=?, quantity=?, description=? WHERE id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, p.getName());
            ps.setString(2, p.getCategory());
            ps.setBigDecimal(3, p.getPrice());
            ps.setInt(4, p.getQuantity());
            ps.setString(5, p.getDescription());
            ps.setInt(6, p.getId());
            ps.executeUpdate();
        }
    }

    public void delete(int id) throws SQLException {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement("DELETE FROM products WHERE id = ?")) {
            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }

    public List<String> categories() throws SQLException {
        List<String> list = new ArrayList<>();
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement("SELECT DISTINCT category FROM products ORDER BY category");
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) list.add(rs.getString(1));
        }
        return list;
    }

    /** ownerId == null -> all products, otherwise only that user's products. */
    public List<Product> recent(int limit, Integer ownerId) throws SQLException {
        StringBuilder sql = new StringBuilder(BASE);
        List<Object> params = new ArrayList<>();
        if (ownerId != null) {
            sql.append(" WHERE p.created_by = ?");
            params.add(ownerId);
        }
        sql.append(" ORDER BY p.created_at DESC, p.id DESC LIMIT ?");
        params.add(limit);
        return query(sql.toString(), params.toArray());
    }

    public List<Product> lowStock(int threshold, Integer ownerId) throws SQLException {
        StringBuilder sql = new StringBuilder(BASE + " WHERE p.quantity <= ?");
        List<Object> params = new ArrayList<>();
        params.add(threshold);
        if (ownerId != null) {
            sql.append(" AND p.created_by = ?");
            params.add(ownerId);
        }
        sql.append(" ORDER BY p.quantity ASC LIMIT 6");
        return query(sql.toString(), params.toArray());
    }

    /** Keys: total (Integer), units (Long), value (BigDecimal), low (Integer), categories (Integer). */
    public Map<String, Object> stats(Integer ownerId) throws SQLException {
        StringBuilder sql = new StringBuilder(
                "SELECT COUNT(*) AS total, COALESCE(SUM(quantity),0) AS units, "
                + "COALESCE(SUM(price*quantity),0) AS inv_value, "
                + "COALESCE(SUM(CASE WHEN quantity <= ? THEN 1 ELSE 0 END),0) AS low, "
                + "COUNT(DISTINCT category) AS cats FROM products");
        if (ownerId != null) sql.append(" WHERE created_by = ?");
        Map<String, Object> m = new LinkedHashMap<>();
        m.put("total", 0);
        m.put("units", 0L);
        m.put("value", BigDecimal.ZERO);
        m.put("low", 0);
        m.put("categories", 0);
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql.toString())) {
            ps.setInt(1, LOW_STOCK_LIMIT);
            if (ownerId != null) ps.setInt(2, ownerId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    m.put("total", rs.getInt("total"));
                    m.put("units", rs.getLong("units"));
                    m.put("value", rs.getBigDecimal("inv_value"));
                    m.put("low", rs.getInt("low"));
                    m.put("categories", rs.getInt("cats"));
                }
            }
        }
        return m;
    }
}
