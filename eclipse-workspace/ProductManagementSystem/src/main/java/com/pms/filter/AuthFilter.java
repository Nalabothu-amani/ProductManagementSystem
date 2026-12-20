package com.pms.filter;

import com.pms.dao.UserDAO;
import com.pms.model.User;

import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;

/**
 * Protects the dashboard, product pages and /admin/*.
 * - must be logged in
 * - account must still be ACTIVE (admin can block a user at any time)
 * - /admin/* is only for ADMIN
 */
@WebFilter(urlPatterns = {"/dashboard", "/products", "/admin/*"})
public class AuthFilter implements Filter {

    private final UserDAO userDAO = new UserDAO();

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse resp = (HttpServletResponse) response;
        HttpSession session = req.getSession(false);
        User sessionUser = session == null ? null : (User) session.getAttribute("user");
        if (sessionUser == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        try {
            User fresh = userDAO.findById(sessionUser.getId());
            if (fresh == null || !User.ACTIVE.equals(fresh.getStatus())) {
                session.invalidate();
                resp.sendRedirect(req.getContextPath() + "/login");
                return;
            }
            session.setAttribute("user", fresh);   // always the latest status / message
            String path = req.getRequestURI().substring(req.getContextPath().length());
            if (path.startsWith("/admin") && !fresh.isAdmin()) {
                resp.sendError(HttpServletResponse.SC_FORBIDDEN);
                return;
            }
        } catch (SQLException e) {
            throw new ServletException("Database error in AuthFilter", e);
        }
        chain.doFilter(request, response);
    }
}
