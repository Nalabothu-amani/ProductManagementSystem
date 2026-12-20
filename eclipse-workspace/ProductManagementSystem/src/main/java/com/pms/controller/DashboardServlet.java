package com.pms.controller;

import com.pms.dao.ProductDAO;
import com.pms.dao.UserDAO;
import com.pms.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;

/** One URL, two dashboards: admin sees everything, a user sees their own area. */
@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final ProductDAO productDAO = new ProductDAO();
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("user");
        try {
            if (user.isAdmin()) {
                req.setAttribute("stats", productDAO.stats(null));
                req.setAttribute("userStats", userDAO.userStats());
                req.setAttribute("recent", productDAO.recent(6, null));
                req.setAttribute("lowStock", productDAO.lowStock(ProductDAO.LOW_STOCK_LIMIT, null));
                req.setAttribute("pendingUsers", userDAO.findByStatus(User.PENDING, 5));
                req.getRequestDispatcher("/WEB-INF/views/admin-dashboard.jsp").forward(req, resp);
            } else {
                Integer me = user.getId();
                req.setAttribute("stats", productDAO.stats(me));
                req.setAttribute("recent", productDAO.recent(5, me));
                req.setAttribute("lowStock", productDAO.lowStock(ProductDAO.LOW_STOCK_LIMIT, me));
                req.getRequestDispatcher("/WEB-INF/views/user-dashboard.jsp").forward(req, resp);
            }
        } catch (SQLException e) {
            throw new ServletException("Could not load dashboard", e);
        }
    }
}
