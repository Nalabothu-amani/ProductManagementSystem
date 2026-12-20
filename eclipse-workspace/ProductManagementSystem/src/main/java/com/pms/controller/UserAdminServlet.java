package com.pms.controller;

import com.pms.dao.UserDAO;
import com.pms.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;

/** Admin only (protected by AuthFilter): approve / block users, send them a message, delete users. */
@WebServlet("/admin/users")
public class UserAdminServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            req.setAttribute("users", userDAO.findAllUsers());
            HttpSession session = req.getSession();
            Object msg = session.getAttribute("flashMsg");
            if (msg != null) {
                req.setAttribute("flashMsg", msg);
                req.setAttribute("flashType", session.getAttribute("flashType"));
                session.removeAttribute("flashMsg");
                session.removeAttribute("flashType");
            }
            req.getRequestDispatcher("/WEB-INF/views/admin-users.jsp").forward(req, resp);
        } catch (SQLException e) {
            throw new ServletException("Could not load users", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String action = req.getParameter("action");
        try {
            int id = Integer.parseInt(req.getParameter("id"));
            if ("status".equals(action)) {
                String status = req.getParameter("status");
                String message = req.getParameter("message") == null ? "" : req.getParameter("message").trim();
                if (message.length() > 255) message = message.substring(0, 255);
                if (User.ACTIVE.equals(status) || User.PENDING.equals(status) || User.BLOCKED.equals(status)) {
                    userDAO.updateStatus(id, status, message);
                    flash(req, "User status updated to " + status + ".", "success");
                } else {
                    flash(req, "Invalid status.", "danger");
                }
            } else if ("delete".equals(action)) {
                userDAO.deleteUser(id);
                flash(req, "User deleted. Their products were kept.", "success");
            }
        } catch (NumberFormatException e) {
            flash(req, "Invalid request.", "danger");
        } catch (SQLException e) {
            throw new ServletException("Database error", e);
        }
        resp.sendRedirect(req.getContextPath() + "/admin/users");
    }

    private static void flash(HttpServletRequest req, String message, String type) {
        HttpSession session = req.getSession();
        session.setAttribute("flashMsg", message);
        session.setAttribute("flashType", type);
    }
}
