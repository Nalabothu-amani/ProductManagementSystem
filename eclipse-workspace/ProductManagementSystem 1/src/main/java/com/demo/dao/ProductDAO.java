package com.demo.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.demo.model.Product;


public class ProductDAO {


    // ==========================
    // ADD PRODUCT
    // ==========================

    public boolean addProduct(Product product) {

        boolean status = false;

        String sql = "INSERT INTO products(product_name,category,brand,price,quantity,description,image,status,created_by) VALUES(?,?,?,?,?,?,?,?,?)";


        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(sql);


            ps.setString(1, product.getProductName());
            ps.setString(2, product.getCategory());
            ps.setString(3, product.getBrand());
            ps.setDouble(4, product.getPrice());
            ps.setInt(5, product.getQuantity());
            ps.setString(6, product.getDescription());
            ps.setString(7, product.getImage());
            ps.setString(8, product.getStatus());
            ps.setInt(9, product.getCreatedBy());


            int row = ps.executeUpdate();


            if(row > 0) {

                status = true;

            }


            con.close();


        } catch(Exception e) {

            e.printStackTrace();

        }


        return status;

    }



    // ==========================
    // GET ALL PRODUCTS
    // ==========================


    public List<Product> getAllProducts(){


        List<Product> list = new ArrayList<>();


        String sql = "SELECT * FROM products";


        try {


            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();



            while(rs.next()){


                Product p = new Product();


                p.setId(rs.getInt("id"));

                p.setProductName(rs.getString("product_name"));

                p.setCategory(rs.getString("category"));

                p.setBrand(rs.getString("brand"));

                p.setPrice(rs.getDouble("price"));

                p.setQuantity(rs.getInt("quantity"));

                p.setDescription(rs.getString("description"));

                p.setImage(rs.getString("image"));

                p.setStatus(rs.getString("status"));

                p.setCreatedBy(rs.getInt("created_by"));


                list.add(p);


            }


            con.close();


        }catch(Exception e){

            e.printStackTrace();

        }



        return list;


    }    // ==========================
    // GET PRODUCT BY ID
    // ==========================

    public Product getProductById(int id) {


        Product p = null;


        String sql = "SELECT * FROM products WHERE id=?";


        try {


            Connection con = DBConnection.getConnection();


            PreparedStatement ps = con.prepareStatement(sql);


            ps.setInt(1, id);


            ResultSet rs = ps.executeQuery();



            if(rs.next()) {


                p = new Product();


                p.setId(rs.getInt("id"));

                p.setProductName(rs.getString("product_name"));

                p.setCategory(rs.getString("category"));

                p.setBrand(rs.getString("brand"));

                p.setPrice(rs.getDouble("price"));

                p.setQuantity(rs.getInt("quantity"));

                p.setDescription(rs.getString("description"));

                p.setImage(rs.getString("image"));

                p.setStatus(rs.getString("status"));

                p.setCreatedBy(rs.getInt("created_by"));


            }


            con.close();



        } catch(Exception e) {


            e.printStackTrace();

        }



        return p;

    }




    // ==========================
    // UPDATE PRODUCT
    // ==========================


    public boolean updateProduct(Product product) {


        boolean status = false;


        String sql = "UPDATE products SET product_name=?,category=?,brand=?,price=?,quantity=?,description=?,image=?,status=? WHERE id=?";



        try {


            Connection con = DBConnection.getConnection();


            PreparedStatement ps = con.prepareStatement(sql);



            ps.setString(1, product.getProductName());

            ps.setString(2, product.getCategory());

            ps.setString(3, product.getBrand());

            ps.setDouble(4, product.getPrice());

            ps.setInt(5, product.getQuantity());

            ps.setString(6, product.getDescription());

            ps.setString(7, product.getImage());

            ps.setString(8, product.getStatus());

            ps.setInt(9, product.getId());



            int row = ps.executeUpdate();



            if(row > 0) {


                status = true;


            }



            con.close();



        } catch(Exception e) {


            e.printStackTrace();


        }



        return status;


    }




    // ==========================
    // DELETE PRODUCT
    // ==========================


    public boolean deleteProduct(int id) {


        boolean status = false;


        String sql = "DELETE FROM products WHERE id=?";



        try {


            Connection con = DBConnection.getConnection();


            PreparedStatement ps = con.prepareStatement(sql);



            ps.setInt(1, id);



            int row = ps.executeUpdate();



            if(row > 0) {


                status = true;


            }



            con.close();



        } catch(Exception e) {


            e.printStackTrace();


        }



        return status;


    }    // ==========================
    // SEARCH PRODUCT
    // ==========================


    public List<Product> searchProduct(String keyword) {


        List<Product> list = new ArrayList<>();


        String sql = "SELECT * FROM products WHERE product_name LIKE ? OR category LIKE ? OR brand LIKE ?";



        try {


            Connection con = DBConnection.getConnection();


            PreparedStatement ps = con.prepareStatement(sql);



            ps.setString(1, "%" + keyword + "%");

            ps.setString(2, "%" + keyword + "%");

            ps.setString(3, "%" + keyword + "%");



            ResultSet rs = ps.executeQuery();



            while(rs.next()) {


                Product p = new Product();



                p.setId(rs.getInt("id"));

                p.setProductName(rs.getString("product_name"));

                p.setCategory(rs.getString("category"));

                p.setBrand(rs.getString("brand"));

                p.setPrice(rs.getDouble("price"));

                p.setQuantity(rs.getInt("quantity"));

                p.setDescription(rs.getString("description"));

                p.setImage(rs.getString("image"));

                p.setStatus(rs.getString("status"));

                p.setCreatedBy(rs.getInt("created_by"));



                list.add(p);



            }


            con.close();



        } catch(Exception e) {


            e.printStackTrace();


        }



        return list;


    }





    // ==========================
    // TOTAL PRODUCTS
    // ==========================


    public int getTotalProducts() {


        int count = 0;



        try {


            Connection con = DBConnection.getConnection();



            String sql = "SELECT COUNT(*) FROM products";



            PreparedStatement ps = con.prepareStatement(sql);



            ResultSet rs = ps.executeQuery();



            if(rs.next()) {


                count = rs.getInt(1);


            }



            con.close();



        } catch(Exception e) {


            e.printStackTrace();


        }



        return count;


    }





    // ==========================
    // AVAILABLE PRODUCTS
    // ==========================


    public int getAvailableProducts() {


        int count = 0;



        try {


            Connection con = DBConnection.getConnection();



            String sql = "SELECT COUNT(*) FROM products WHERE quantity > 0";



            PreparedStatement ps = con.prepareStatement(sql);



            ResultSet rs = ps.executeQuery();



            if(rs.next()) {


                count = rs.getInt(1);


            }



            con.close();



        } catch(Exception e) {


            e.printStackTrace();


        }



        return count;


    }





    // ==========================
    // OUT OF STOCK PRODUCTS
    // ==========================


    public int getOutOfStockProducts() {


        int count = 0;



        try {


            Connection con = DBConnection.getConnection();



            String sql = "SELECT COUNT(*) FROM products WHERE quantity = 0";



            PreparedStatement ps = con.prepareStatement(sql);



            ResultSet rs = ps.executeQuery();



            if(rs.next()) {


                count = rs.getInt(1);


            }



            con.close();



        } catch(Exception e) {


            e.printStackTrace();


        }



        return count;



    }
}