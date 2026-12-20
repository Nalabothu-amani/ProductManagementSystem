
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

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private static final String VIEW = "/WEB-INF/views/login.jsp";

    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session != null && session.getAttribute("user") != null) {
            resp.sendRedirect(req.getContextPath() + "/dashboard");
            return;
        }

        req.getRequestDispatcher(VIEW).forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");

        String email = req.getParameter("email") == null
                ? ""
                : req.getParameter("email").trim().toLowerCase();

        String password = req.getParameter("password") == null
                ? ""
                : req.getParameter("password");

        try {

            User user = (email.isEmpty() || password.isEmpty())
                    ? null
                    : userDAO.authenticate(email, password);

            if (user == null) {
                fail(req, resp, email, "Invalid email or password.");
                return;
            }

            // Only blocked accounts are prevented from logging in.
            if (User.BLOCKED.equals(user.getStatus())) {
                fail(req, resp, email,
                        "Your account has been blocked by the admin.");
                return;
            }

            // Login successful
            HttpSession old = req.getSession(false);

            if (old != null) {
                old.invalidate();
            }

            HttpSession session = req.getSession(true);
            session.setAttribute("user", user);

            resp.sendRedirect(req.getContextPath() + "/dashboard");

        } catch (SQLException e) {
            throw new ServletException("Database error during login", e);
        }
    }

    private void fail(HttpServletRequest req,
                      HttpServletResponse resp,
                      String email,
                      String msg)
            throws ServletException, IOException {

        req.setAttribute("error", msg);
        req.setAttribute("email", email);

        req.getRequestDispatcher(VIEW).forward(req, resp);
    }
}
