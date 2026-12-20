package com.pms.controller;

import com.pms.dao.UserDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private static final String VIEW = "/WEB-INF/views/register.jsp";
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher(VIEW).forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String name = trim(req.getParameter("fullName"));
        String email = trim(req.getParameter("email")).toLowerCase();
        String password = req.getParameter("password") == null ? "" : req.getParameter("password");
        String confirm = req.getParameter("confirm") == null ? "" : req.getParameter("confirm");

        List<String> errors = new ArrayList<>();
        if (name.length() < 2 || name.length() > 100) errors.add("Full name must be 2 to 100 characters.");
        if (email.length() > 120 || !email.matches("^[^@\\s]+@[^@\\s]+\\.[^@\\s]+$"))
            errors.add("Enter a valid email address.");
        if (password.length() < 6) errors.add("Password must be at least 6 characters.");
        if (!password.equals(confirm)) errors.add("Passwords do not match.");

        try {
            if (errors.isEmpty() && userDAO.emailExists(email)) errors.add("This email is already registered.");
            if (errors.isEmpty()) {
                userDAO.register(name, email, password);
                resp.sendRedirect(req.getContextPath() + "/login?registered=1");
                return;
            }
        } catch (SQLException e) {
            throw new ServletException("Database error during registration", e);
        }
        req.setAttribute("errors", errors);
        req.setAttribute("fullName", name);
        req.setAttribute("email", email);
        req.getRequestDispatcher(VIEW).forward(req, resp);
    }

    private static String trim(String s) {
        return s == null ? "" : s.trim();
    }
}
