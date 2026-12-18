package com.demo.controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.demo.dao.ProductDAO;
import com.demo.model.Product;


@WebServlet("/products")
public class ProductServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private ProductDAO productDAO;


    @Override
    public void init() throws ServletException {

        productDAO = new ProductDAO();

    }



    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {


        String action = request.getParameter("action");


        if(action == null) {

            action = "list";

        }


        switch(action) {


        case "add":

            request.getRequestDispatcher("add-product.jsp")
                   .forward(request, response);

            break;



        case "edit":

            editProduct(request,response);

            break;



        case "delete":

            deleteProduct(request,response);

            break;



        case "search":

            searchProduct(request,response);

            break;



        default:

            listProducts(request,response);

            break;

        }

    }




    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {


        String action=request.getParameter("action");


        if("insert".equals(action)) {


            insertProduct(request,response);


        } 
        else if("update".equals(action)) {


            updateProduct(request,response);

        }


    }





    // LIST PRODUCTS

    private void listProducts(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {


        List<Product> products = productDAO.getAllProducts();


        request.setAttribute("products", products);


        request.getRequestDispatcher("product-list.jsp")
               .forward(request,response);

    }





    // INSERT PRODUCT

    private void insertProduct(HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {


        Product product = new Product();


        product.setProductName(
                request.getParameter("productName"));


        product.setCategory(
                request.getParameter("category"));


        product.setBrand(
                request.getParameter("brand"));


        product.setPrice(
                Double.parseDouble(request.getParameter("price")));


        product.setQuantity(
                Integer.parseInt(request.getParameter("quantity")));


        product.setDescription(
                request.getParameter("description"));


        product.setImage("default.png");


        product.setStatus("AVAILABLE");


        product.setCreatedBy(1);



        productDAO.addProduct(product);



        response.sendRedirect("products");

    }





    // EDIT PRODUCT

    private void editProduct(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {


        int id=Integer.parseInt(
                request.getParameter("id"));



        Product product =
                productDAO.getProductById(id);



        request.setAttribute("product", product);



        request.getRequestDispatcher("edit-product.jsp")
               .forward(request,response);


    }





    // UPDATE PRODUCT

    private void updateProduct(HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {


        Product product=new Product();



        product.setId(
                Integer.parseInt(request.getParameter("id")));



        product.setProductName(
                request.getParameter("productName"));



        product.setCategory(
                request.getParameter("category"));



        product.setBrand(
                request.getParameter("brand"));



        product.setPrice(
                Double.parseDouble(request.getParameter("price")));



        product.setQuantity(
                Integer.parseInt(request.getParameter("quantity")));



        product.setDescription(
                request.getParameter("description"));



        product.setImage(
                request.getParameter("image"));



        product.setStatus("AVAILABLE");



        productDAO.updateProduct(product);



        response.sendRedirect("products");


    }





    // DELETE PRODUCT

    private void deleteProduct(HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {


        int id=Integer.parseInt(
                request.getParameter("id"));



        productDAO.deleteProduct(id);



        response.sendRedirect("products");


    }





    // SEARCH PRODUCT

    private void searchProduct(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {


        String keyword=request.getParameter("keyword");



        List<Product> products =
                productDAO.searchProduct(keyword);



        request.setAttribute("products", products);



        request.getRequestDispatcher("product-list.jsp")
               .forward(request,response);


    }


}