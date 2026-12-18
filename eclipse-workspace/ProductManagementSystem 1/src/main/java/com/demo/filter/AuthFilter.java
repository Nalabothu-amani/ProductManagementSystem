package com.demo.filter;

import java.io.IOException;

import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.FilterConfig;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;


@WebFilter("/*")
public class AuthFilter implements Filter {


    @Override
    public void init(FilterConfig filterConfig) throws ServletException {

    }


    @Override
    public void doFilter(ServletRequest request,
                         ServletResponse response,
                         FilterChain chain)
            throws IOException, ServletException {


        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;


        String uri = req.getRequestURI();


        // Allow public pages and resources
        if (uri.endsWith("login.jsp")
                || uri.endsWith("register.jsp")
                || uri.contains("/auth")
                || uri.contains("/css/")
                || uri.contains("/js/")
                || uri.contains("/images/")) {


            chain.doFilter(request, response);
            return;
        }


        HttpSession session = req.getSession(false);


        // Check login
        if (session == null || session.getAttribute("user") == null) {


            res.sendRedirect(req.getContextPath() + "/login.jsp");
            return;

        }


        // Check Admin pages
        if (uri.contains("admin-dashboard.jsp")
                || uri.contains("/users")
                || uri.contains("/products")
                || uri.contains("reports.jsp")) {


            String role = (String) session.getAttribute("role");


            if (!"ADMIN".equalsIgnoreCase(role)) {


                res.sendRedirect(req.getContextPath()
                        + "/user-dashboard.jsp");

                return;

            }

        }


        chain.doFilter(request, response);

    }


    @Override
    public void destroy() {

    }

}