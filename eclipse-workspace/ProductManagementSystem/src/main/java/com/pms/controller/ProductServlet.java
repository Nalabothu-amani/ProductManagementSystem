
package com.pms.controller;

import com.pms.dao.ProductDAO;
import com.pms.model.Product;
import com.pms.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import java.io.IOException;
import java.math.BigDecimal;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/products")
public class ProductServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private static final String FORM =
            "/WEB-INF/views/product-form.jsp";

    private static final String LIST =
            "/WEB-INF/views/product-list.jsp";

    private final ProductDAO dao = new ProductDAO();

    @Override
    protected void doGet(HttpServletRequest req,
                         HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getParameter("action");

        if (action == null) {
            action = "list";
        }

        User user = currentUser(req);

        try {

            switch (action) {

                case "new":

                    // Both Admin and Users can add new products
                    req.setAttribute("product", new Product());
                    req.setAttribute("categories", dao.categories());

                    req.getRequestDispatcher(FORM).forward(req, resp);
                    break;

                case "edit":

                    // Only Admin can edit products
                    if (!user.isAdmin()) {
                        flash(req, "Only Admin can edit products.", "danger");
                        resp.sendRedirect(req.getContextPath() + "/products");
                        return;
                    }

                    Product p = dao.findById(
                            Integer.parseInt(req.getParameter("id"))
                    );

                    if (p == null) {
                        flash(req, "Product not found.", "danger");
                        resp.sendRedirect(req.getContextPath() + "/products");
                        return;
                    }

                    req.setAttribute("product", p);
                    req.setAttribute("categories", dao.categories());

                    req.getRequestDispatcher(FORM).forward(req, resp);
                    break;

                default:

                    showList(req, resp);
                    break;
            }

        } catch (NumberFormatException e) {

            resp.sendRedirect(req.getContextPath() + "/products");

        } catch (SQLException e) {

            throw new ServletException("Database error", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req,
                          HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");

        String action = req.getParameter("action");

        User user = currentUser(req);

        try {

            if ("delete".equals(action)) {

                // Only Admin can delete products
                if (!user.isAdmin()) {
                    flash(req, "Only Admin can delete products.", "danger");
                    resp.sendRedirect(req.getContextPath() + "/products");
                    return;
                }

                int id = Integer.parseInt(req.getParameter("id"));

                Product existing = dao.findById(id);

                if (existing == null) {
                    flash(req, "Product not found.", "danger");
                } else {
                    dao.delete(id);
                    flash(req, "Product deleted successfully.", "success");
                }

                resp.sendRedirect(req.getContextPath() + "/products");

            } else if ("save".equals(action)) {

                // Users can insert new products, but cannot update existing ones
                String idStr = trim(req.getParameter("id"));

                if (!user.isAdmin() && !idStr.isEmpty()) {
                    flash(req, "You do not have permission to edit products.", "danger");
                    resp.sendRedirect(req.getContextPath() + "/products");
                    return;
                }

                save(req, resp, user);

            } else {

                resp.sendRedirect(req.getContextPath() + "/products");
            }

        } catch (NumberFormatException e) {

            resp.sendRedirect(req.getContextPath() + "/products");

        } catch (SQLException e) {

            throw new ServletException("Database error", e);
        }
    }

    private void showList(HttpServletRequest req,
                          HttpServletResponse resp)
            throws SQLException, ServletException, IOException {

        String keyword = req.getParameter("keyword");
        String category = req.getParameter("category");

        // Display all products to Admin and Users
        req.setAttribute("products",
                dao.findAll(keyword, category));

        req.setAttribute("categories", dao.categories());

        req.setAttribute("keyword",
                keyword == null ? "" : keyword);

        req.setAttribute("selectedCategory",
                category == null ? "" : category);

        HttpSession session = req.getSession();

        Object msg = session.getAttribute("flashMsg");

        if (msg != null) {

            req.setAttribute("flashMsg", msg);

            req.setAttribute("flashType",
                    session.getAttribute("flashType"));

            session.removeAttribute("flashMsg");
            session.removeAttribute("flashType");
        }

        req.getRequestDispatcher(LIST).forward(req, resp);
    }

    private void save(HttpServletRequest req,
                      HttpServletResponse resp,
                      User user)
            throws SQLException, ServletException, IOException {

        Product p = new Product();

        String idStr = trim(req.getParameter("id"));

        Product existing = null;

        if (!idStr.isEmpty()) {

            p.setId(Integer.parseInt(idStr));

            existing = dao.findById(p.getId());

            if (existing == null) {
                flash(req, "Product not found.", "danger");
                resp.sendRedirect(req.getContextPath() + "/products");
                return;
            }

            // Extra security: only Admin can update
            if (!user.isAdmin()) {
                flash(req, "Only Admin can edit products.", "danger");
                resp.sendRedirect(req.getContextPath() + "/products");
                return;
            }
        }

        p.setName(trim(req.getParameter("name")));
        p.setCategory(trim(req.getParameter("category")));
        p.setDescription(trim(req.getParameter("description")));

        List<String> errors = new ArrayList<>();

        if (p.getName().isEmpty()) {
            errors.add("Product name is required.");
        }

        if (p.getName().length() > 100) {
            errors.add("Product name must be 100 characters or fewer.");
        }

        if (p.getCategory().isEmpty()) {
            errors.add("Category is required.");
        }

        if (p.getCategory().length() > 50) {
            errors.add("Category must be 50 characters or fewer.");
        }

        try {

            BigDecimal price =
                    new BigDecimal(trim(req.getParameter("price")));

            if (price.signum() < 0) {
                errors.add("Price cannot be negative.");
            }

            p.setPrice(price);

        } catch (NumberFormatException e) {

            errors.add("Price must be a valid number.");
        }

        try {

            int qty =
                    Integer.parseInt(trim(req.getParameter("quantity")));

            if (qty < 0) {
                errors.add("Quantity cannot be negative.");
            }

            p.setQuantity(qty);

        } catch (NumberFormatException e) {

            errors.add("Quantity must be a whole number.");
        }

        if (!errors.isEmpty()) {

            req.setAttribute("errors", errors);
            req.setAttribute("product", p);
            req.setAttribute("categories", dao.categories());

            req.getRequestDispatcher(FORM).forward(req, resp);
            return;
        }

        if (existing != null) {

            dao.update(p);

            flash(req, "Product updated successfully.", "success");

        } else {

            // Record the user who added the product
            p.setCreatedBy(user.getId());

            dao.insert(p);

            flash(req, "Product added successfully.", "success");
        }

        resp.sendRedirect(req.getContextPath() + "/products");
    }

    private static User currentUser(HttpServletRequest req) {
        return (User) req.getSession().getAttribute("user");
    }

    private static String trim(String s) {
        return s == null ? "" : s.trim();
    }

    private static void flash(HttpServletRequest req,
                              String message,
                              String type) {

        HttpSession session = req.getSession();

        session.setAttribute("flashMsg", message);
        session.setAttribute("flashType", type);
    }
}
